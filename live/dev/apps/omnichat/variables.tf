variable "aws_region" {
  type = string
}

variable "terraform_role_arn" {
  description = "Short-lived CI role used to manage the dev AWS account."
  type        = string
}

variable "state_bucket" {
  description = "Bucket containing network and platform remote state."
  type        = string
}

variable "state_region" {
  type = string
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "app_name" {
  type    = string
  default = "omnichat"
}

variable "image_uri" {
  description = "Approved image reference. Production should use a digest."
  type        = string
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
  description = "Security groups supplied by the platform/network composition."
  type        = list(string)
}

variable "execution_role_arn" {
  type = string
}

variable "task_role_arn" {
  type = string
}

variable "alb_listener_arn" {
  type    = string
  default = null
}
