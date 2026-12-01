variable "load_balancer_dimension" {
  description = "CloudWatch LoadBalancer dimension for the production ALB."
  type        = string
}

module "alarms" {
  source = "../../../modules/observability"

  name = "omnichat-prod"

  alarms = {
    alb_5xx = {
      namespace           = "AWS/ApplicationELB"
      metric_name         = "HTTPCode_ELB_5XX_Count"
      statistic           = "Sum"
      comparison_operator = "GreaterThanThreshold"
      threshold           = 5
      period              = 60
      evaluation_periods  = 5
      datapoints_to_alarm = 3
      dimensions = {
        LoadBalancer = var.load_balancer_dimension
      }
    }
  }

  tags = { Environment = "prod" }
}

output "sns_topic_arn" {
  value = module.alarms.sns_topic_arn
}

output "alarm_arns" {
  value = module.alarms.alarm_arns
}
