variable "identifier" {
  description = "Unique RDS instance identifier."
  type        = string
}

variable "engine_version" {
  description = "PostgreSQL engine version."
  type        = string
}

variable "instance_class" {
  description = "RDS instance class."
  type        = string
}

variable "allocated_storage" {
  description = "Allocated storage in gigabytes."
  type        = number
}

variable "database_name" {
  description = "Initial database name."
  type        = string
}

variable "master_username" {
  description = "Master username. The password is generated and managed by AWS."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private database subnet IDs."
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security groups allowed to access PostgreSQL."
  type        = list(string)
}

variable "multi_az" {
  description = "Enable a synchronous standby in another AZ."
  type        = bool
  default     = false
}

variable "backup_retention_days" {
  description = "Automated backup retention period."
  type        = number
  default     = 1
}

variable "deletion_protection" {
  description = "Protect the database from accidental deletion."
  type        = bool
  default     = false
}

variable "apply_immediately" {
  description = "Apply changes immediately. Keep false in production."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
