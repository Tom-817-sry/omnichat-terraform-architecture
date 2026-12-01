variable "state_bucket" {
  type = string
}

variable "state_region" {
  type = string
}

variable "image_uri" {
  type = string
}

variable "desired_count" {
  type = number
}

variable "min_capacity" {
  type = number
}

variable "max_capacity" {
  type = number
}

variable "task_cpu" {
  type = number
}

variable "task_memory" {
  type = number
}

variable "app_security_group_ids" {
  type = list(string)
}

variable "execution_role_arn" {
  type = string
}

variable "task_role_arn" {
  type = string
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "prod/network/terraform.tfstate"
    region = var.state_region
  }
}

data "terraform_remote_state" "platform" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "prod/platform/terraform.tfstate"
    region = var.state_region
  }
}

data "terraform_remote_state" "alb_waf" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "prod/alb-waf/terraform.tfstate"
    region = var.state_region
  }
}

module "omnichat" {
  source = "../../../../modules/ecs-service"

  name               = "omnichat"
  environment        = "prod"
  cluster_arn        = data.terraform_remote_state.platform.outputs.cluster_arn
  cluster_name       = data.terraform_remote_state.platform.outputs.cluster_name
  image_uri          = var.image_uri
  desired_count      = var.desired_count
  min_capacity       = var.min_capacity
  max_capacity       = var.max_capacity
  cpu                = var.task_cpu
  memory             = var.task_memory
  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  private_subnet_ids = values(data.terraform_remote_state.network.outputs.private_subnet_ids)
  security_group_ids = var.app_security_group_ids
  execution_role_arn = var.execution_role_arn
  task_role_arn      = var.task_role_arn
  alb_listener_arn   = data.terraform_remote_state.alb_waf.outputs.https_listener_arn
  log_retention_days = 30
  tags               = { Environment = "prod" }
}

output "service_name" {
  value = module.omnichat.service_name
}

output "service_arn" {
  value = module.omnichat.service_arn
}

output "cluster_name" {
  value = data.terraform_remote_state.platform.outputs.cluster_name
}
