# Omnichat Terraform Multi-Account Reference Architecture

This repository is an interview-ready **Terraform design pseudocode**. It shows how to structure one application across four isolated AWS accounts while keeping the reusable infrastructure small and the blast radius of each change controlled.

> This is intentionally not a turnkey deployment. Account IDs, role ARNs, state buckets, hostnames, CIDRs, and image URIs are placeholders. Validate provider and engine-specific behaviour before applying it to a real AWS account.

![Terraform multi-account architecture](docs/terraform-q1-architecture.png)

## Design in one sentence

**Modules define reusable contracts, `live/` compositions assemble each AWS account, and each independently changeable component has its own remote state.**

## Account topology

| Account | Responsibility | Independent state boundaries |
|---|---|---|
| `internal` | Shared ECR repositories, internal services, private VPC, peering hub | `network`, `ecr`, `services`, `peering` |
| `dev` | One small Fargate task and inexpensive data services | `network`, `platform`, `data`, `apps/omnichat`, `scheduler` |
| `staging` | Two Fargate tasks and a production-like integration path | `network`, `platform`, `data`, `apps/omnichat` |
| `prod` | Autoscaled customer traffic, Multi-AZ data, DR, WAF, paging | `network`, `platform`, `data`, `apps/omnichat`, `alb-waf`, `alarms`, `dr` |

Each AWS account is selected by a short-lived CI role through `assume_role`. No static AWS credentials belong in this repository.

## Repository layout

```text
.
├── modules/
│   ├── network/               # VPC, subnets, NAT, routes, security groups
│   ├── ecs-cluster/           # Shared ECS cluster per environment
│   ├── ecs-service/           # Task definition, ECS service, autoscaling
│   ├── rds/                   # PostgreSQL instance and retention settings
│   ├── ecr/                   # Shared repositories and cross-account policy
│   ├── vpc-peering/           # Peering, acceptance and routes
│   ├── alb-waf/               # Public ALB and WAF for production
│   └── alarms/                # SNS and CloudWatch alarms
│
└── live/
    ├── _root-template/        # Standard provider/backend contract
    ├── internal/
    │   ├── network/
    │   ├── ecr/
    │   ├── services/
    │   └── peering/
    ├── dev/
    │   ├── network/
    │   ├── platform/
    │   ├── data/
    │   ├── apps/omnichat/
    │   └── scheduler/
    ├── staging/
    │   ├── network/
    │   ├── platform/
    │   ├── data/
    │   └── apps/omnichat/
    └── prod/
        ├── network/
        ├── platform/
        ├── data/
        ├── apps/omnichat/
        ├── alb-waf/
        ├── alarms/
        └── dr/
```

Each `live/` leaf is a Terraform root with its own state, provider configuration, and plan/apply lifecycle. The fully materialized example is [`live/dev/apps/omnichat`](live/dev/apps/omnichat); the other compositions keep the interview pseudocode compact and refer to the same root contract in [`live/_root-template`](live/_root-template).

Only the dev application root includes the full scaffold by design. To prepare another pseudocode root for a real `terraform init`, copy the root-template files into that directory and supply its account-specific role ARN and backend key.

## Why this structure

### Reusable modules

The application's ECS, RDS, NAT and monitoring logic exists once. Environment-specific values are module inputs rather than copies of resource blocks.

### Environment compositions

`live/dev`, `live/staging`, and `live/prod` remain separate roots because they use different AWS accounts, different state permissions, different approval rules, and prod-only resources. Terraform workspaces alone do not model those differences cleanly.

### Scoped remote state

Network, data, application, ALB/WAF, alarms and DR changes do not share one giant state. A failed application deployment therefore does not place database, edge-facing or disaster-recovery resources in the same state lock and blast radius.

Example state keys:

```text
internal/network/terraform.tfstate
internal/ecr/terraform.tfstate
dev/platform/terraform.tfstate
dev/apps/omnichat/terraform.tfstate
staging/apps/omnichat/terraform.tfstate
prod/platform/terraform.tfstate
prod/data/terraform.tfstate
prod/apps/omnichat/terraform.tfstate
prod/alb-waf/terraform.tfstate
prod/alarms/terraform.tfstate
prod/dr/terraform.tfstate
```

The backend bucket and locking mechanism are placeholders in `backend.hcl`. Use encrypted remote storage and locking in the real implementation.

## Where each difference lives

| Difference | Destination |
|---|---|
| Fargate desired count, CPU and memory | Environment-specific `terraform.tfvars` under `apps/omnichat` |
| Nightly scale-to-zero | `live/dev/scheduler` |
| RDS single-AZ versus Multi-AZ and retention | `live/<env>/data` input values |
| One NAT versus one NAT per AZ | `live/<env>/network` input values |
| Shared ECR repositories | `live/internal/ecr` |
| Internal services | `live/internal/services` |
| VPC Peering | `live/internal/peering` with peer-provider aliases |
| Production DB replica in another region | `live/prod/dr` and an `aws.dr` provider |
| Production ALB and WAF | `live/prod/alb-waf` and `modules/alb-waf` |
| Paging alarms | `live/prod/alarms` and `modules/alarms` |

## Two independent network paths

These paths are deliberately not conflated:

### Container image pull

```text
ECS task
  -> IAM task execution role
  -> repository policy in the internal account
  -> ECR VPC endpoint or NAT Gateway
  -> shared ECR
```

VPC Peering is not the normal image-pull path for the managed ECR service.

### Private internal services

```text
dev/staging/prod VPC
  <-> VPC Peering
  <-> routes and security groups
  <-> internal VPC
```

Cross-account ECR access is primarily an **authorisation** concern plus a route to the AWS service. Internal-service connectivity is a **private network** concern.

## Standard root contract

Every runnable live root should contain the following files. The template files are in [`live/_root-template`](live/_root-template), and the dev application root demonstrates them together.

```text
versions.tf       # Terraform/provider constraints and S3 backend declaration
providers.tf      # Region, account role assumption and default tags
backend.hcl       # Environment-specific remote state key
main.tf           # Composition of modules and stack outputs
terraform.tfvars  # Non-secret environment differences
```

Initialise and plan one stack independently:

```bash
cd live/dev/apps/omnichat
terraform init -backend-config=backend.hcl
terraform fmt -check
terraform validate
terraform plan -out=tfplan
```

CI applies only the reviewed plan:

```bash
terraform apply tfplan
```

## Extending the design

### Add a new environment

1. Create a new AWS account and assume-role target.
2. Copy the four live environment compositions needed by the product: network, data, platform/app, and optional scheduler.
3. Add unique backend keys.
4. Add its VPC peer to `internal/peering`.
5. Add its execution-role principal to the shared ECR repository policy.
6. Add the account to CI, with the same production approval gate as customer traffic.

### Add a new application service

1. Create the service under each environment's `apps/<service-name>` root.
2. Reuse `modules/ecs-service`.
3. Give each service its own state and deployment pipeline.
4. Keep the ECS cluster in a shared environment platform state rather than recreating it per service.

### Change production-only infrastructure

Change `live/prod/alb-waf`, `live/prod/alarms`, or `live/prod/dr` independently. These roots have separate plans and approvals from normal application releases.

## Interview summary

I would explain the trade-offs in this order:

1. **Accounts** provide the strongest isolation boundary.
2. **Modules** encode the repeated application contract.
3. **Live compositions** make environment differences visible.
4. **Per-component states** limit lock and blast-radius scope.
5. **CI plan artefacts and protected applies** make production change controlled and auditable.
