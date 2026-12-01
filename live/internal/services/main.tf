variable "state_bucket" {
  type = string
}

variable "state_region" {
  type = string
}

variable "services" {
  type = map(object({
    image_uri     = string
    desired_count = number
    cpu           = number
    memory        = number
  }))
}

variable "execution_role_arn" {
  type = string
}

variable "task_role_arn" {
  type = string
}

variable "app_security_group_ids" {
  type = list(string)
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "internal/network/terraform.tfstate"
    region = var.state_region
  }
}

module "ecs_cluster" {
  source = "../../../modules/ecs-cluster"

  name = "omnichat-internal"
  tags = { Environment = "internal" }
}

module "service" {
  source   = "../../../modules/ecs-service"
  for_each = var.services

  name               = each.key
  environment        = "internal"
  cluster_arn        = module.ecs_cluster.cluster_arn
  cluster_name       = module.ecs_cluster.cluster_name
  image_uri          = each.value.image_uri
  desired_count      = each.value.desired_count
  min_capacity       = each.value.desired_count
  max_capacity       = each.value.desired_count
  cpu                = each.value.cpu
  memory             = each.value.memory
  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  private_subnet_ids = values(data.terraform_remote_state.network.outputs.private_subnet_ids)
  security_group_ids = var.app_security_group_ids
  execution_role_arn = var.execution_role_arn
  task_role_arn      = var.task_role_arn
  log_retention_days = 30
  tags               = { Environment = "internal" }
}

output "cluster_name" {
  value = module.ecs_cluster.cluster_name
}

output "service_names" {
  value = { for name, service in module.service : name => service.service_name }
}
