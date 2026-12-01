variable "aws_region" {
  type = string
}

variable "state_bucket" {
  type = string
}

variable "state_region" {
  type = string
}

variable "internal_terraform_role_arn" {
  type = string
}

variable "dev_terraform_role_arn" {
  type = string
}

variable "staging_terraform_role_arn" {
  type = string
}

variable "prod_terraform_role_arn" {
  type = string
}

data "terraform_remote_state" "internal" {
  backend = "s3"
  config = {
    bucket = var.state_bucket
    key    = "internal/network/terraform.tfstate"
    region = var.state_region
  }
}

data "terraform_remote_state" "dev" {
  backend = "s3"
  config = {
    bucket = var.state_bucket
    key    = "dev/network/terraform.tfstate"
    region = var.state_region
  }
}

data "terraform_remote_state" "staging" {
  backend = "s3"
  config = {
    bucket = var.state_bucket
    key    = "staging/network/terraform.tfstate"
    region = var.state_region
  }
}

data "terraform_remote_state" "prod" {
  backend = "s3"
  config = {
    bucket = var.state_bucket
    key    = "prod/network/terraform.tfstate"
    region = var.state_region
  }
}

module "dev" {
  source = "../../../modules/vpc-peering"

  providers = {
    aws      = aws
    aws.peer = aws.dev
  }

  name                      = "internal-to-dev"
  requester_vpc_id          = data.terraform_remote_state.internal.outputs.vpc_id
  accepter_vpc_id           = data.terraform_remote_state.dev.outputs.vpc_id
  accepter_account_id       = "111111111111"
  accepter_region           = var.aws_region
  requester_cidr            = data.terraform_remote_state.internal.outputs.vpc_cidr
  accepter_cidr             = data.terraform_remote_state.dev.outputs.vpc_cidr
  requester_route_table_ids = values(data.terraform_remote_state.internal.outputs.private_route_table_ids)
  accepter_route_table_ids  = values(data.terraform_remote_state.dev.outputs.private_route_table_ids)
}

module "staging" {
  source = "../../../modules/vpc-peering"

  providers = {
    aws      = aws
    aws.peer = aws.staging
  }

  name                      = "internal-to-staging"
  requester_vpc_id          = data.terraform_remote_state.internal.outputs.vpc_id
  accepter_vpc_id           = data.terraform_remote_state.staging.outputs.vpc_id
  accepter_account_id       = "333333333333"
  accepter_region           = var.aws_region
  requester_cidr            = data.terraform_remote_state.internal.outputs.vpc_cidr
  accepter_cidr             = data.terraform_remote_state.staging.outputs.vpc_cidr
  requester_route_table_ids = values(data.terraform_remote_state.internal.outputs.private_route_table_ids)
  accepter_route_table_ids  = values(data.terraform_remote_state.staging.outputs.private_route_table_ids)
}

module "prod" {
  source = "../../../modules/vpc-peering"

  providers = {
    aws      = aws
    aws.peer = aws.prod
  }

  name                      = "internal-to-prod"
  requester_vpc_id          = data.terraform_remote_state.internal.outputs.vpc_id
  accepter_vpc_id           = data.terraform_remote_state.prod.outputs.vpc_id
  accepter_account_id       = "222222222222"
  accepter_region           = var.aws_region
  requester_cidr            = data.terraform_remote_state.internal.outputs.vpc_cidr
  accepter_cidr             = data.terraform_remote_state.prod.outputs.vpc_cidr
  requester_route_table_ids = values(data.terraform_remote_state.internal.outputs.private_route_table_ids)
  accepter_route_table_ids  = values(data.terraform_remote_state.prod.outputs.private_route_table_ids)
}

output "peering_ids" {
  value = {
    dev     = module.dev.peering_connection_id
    staging = module.staging.peering_connection_id
    prod    = module.prod.peering_connection_id
  }
}
