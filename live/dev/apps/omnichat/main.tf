locals {
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Project     = "omnichat"
    Stack       = "apps/${var.app_name}"
  }
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "dev/network/terraform.tfstate"
    region = var.state_region
  }
}

data "terraform_remote_state" "platform" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "dev/platform/terraform.tfstate"
    region = var.state_region
  }
}

module "omnichat" {
  source = "../../../../modules/ecs-service"

  name        = var.app_name
  environment = var.environment
  cluster_arn = data.terraform_remote_state.platform.outputs.cluster_arn

  cluster_name = data.terraform_remote_state.platform.outputs.cluster_name
  image_uri    = var.image_uri

  desired_count = var.desired_count
  min_capacity  = var.min_capacity
  max_capacity  = var.max_capacity
  cpu           = var.task_cpu
  memory        = var.task_memory

  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  private_subnet_ids = values(data.terraform_remote_state.network.outputs.private_subnet_ids)
  security_group_ids = var.app_security_group_ids
  execution_role_arn = var.execution_role_arn
  task_role_arn      = var.task_role_arn
  alb_listener_arn   = var.alb_listener_arn
  log_retention_days = 7
  tags               = local.common_tags
}
