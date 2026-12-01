variable "state_bucket" {
  type = string
}

variable "state_region" {
  type = string
}

variable "timezone" {
  type    = string
  default = "Asia/Hong_Kong"
}

data "terraform_remote_state" "app" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "dev/apps/omnichat/terraform.tfstate"
    region = var.state_region
  }
}

locals {
  resource_id = "service/${data.terraform_remote_state.app.outputs.cluster_name}/${data.terraform_remote_state.app.outputs.service_name}"
}

resource "aws_applicationautoscaling_scheduled_action" "scale_down" {
  name               = "omnichat-dev-scale-down"
  service_namespace  = "ecs"
  resource_id        = local.resource_id
  scalable_dimension = "ecs:service:DesiredCount"
  schedule           = "cron(0 19 * * ? *)"
  timezone           = var.timezone

  scalable_target_action {
    min_capacity = 0
    max_capacity = 0
  }
}

resource "aws_applicationautoscaling_scheduled_action" "scale_up" {
  name               = "omnichat-dev-scale-up"
  service_namespace  = "ecs"
  resource_id        = local.resource_id
  scalable_dimension = "ecs:service:DesiredCount"
  schedule           = "cron(0 8 ? * MON-FRI *)"
  timezone           = var.timezone

  scalable_target_action {
    min_capacity = 1
    max_capacity = 1
  }
}
