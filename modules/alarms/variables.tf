variable "name" {
  description = "Alarm and SNS name prefix."
  type        = string
}

variable "alarms" {
  description = "Metric alarms that should page the on-call team."
  type = map(object({
    namespace           = string
    metric_name         = string
    statistic           = string
    comparison_operator = string
    threshold           = number
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    dimensions          = map(string)
  }))
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
