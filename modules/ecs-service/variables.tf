variable "name" {
  description = "Application service name."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
}

variable "cluster_arn" {
  description = "ARN of the shared ECS cluster."
  type        = string
}

variable "cluster_name" {
  description = "Name of the shared ECS cluster."
  type        = string
}

variable "image_uri" {
  description = "Immutable container image reference. Prefer a digest in production."
  type        = string
}

variable "desired_count" {
  description = "Initial ECS task count."
  type        = number
}

variable "min_capacity" {
  description = "Minimum autoscaling task count."
  type        = number
}

variable "max_capacity" {
  description = "Maximum autoscaling task count."
  type        = number
}

variable "cpu" {
  description = "Fargate task CPU units."
  type        = number
}

variable "memory" {
  description = "Fargate task memory in MiB."
  type        = number
}

variable "container_port" {
  description = "Port exposed by the application container."
  type        = number
  default     = 8080
}

variable "vpc_id" {
  description = "VPC containing the service."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnets used by the ECS tasks."
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security groups attached to the ECS tasks."
  type        = list(string)
}

variable "execution_role_arn" {
  description = "ECS task execution role, including ECR pull and log permissions."
  type        = string
}

variable "task_role_arn" {
  description = "Application task role for runtime AWS access."
  type        = string
}

variable "alb_listener_arn" {
  description = "Optional shared ALB listener ARN. Leave null for jobs or private services."
  type        = string
  default     = null
}

variable "alb_listener_rule_priority" {
  description = "Priority for the ALB listener rule."
  type        = number
  default     = 100
}

variable "health_check_path" {
  description = "ALB target-group health check path."
  type        = string
  default     = "/health"
}

variable "log_retention_days" {
  description = "CloudWatch log retention period."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
