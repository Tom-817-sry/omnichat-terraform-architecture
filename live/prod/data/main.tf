variable "state_bucket" {
  type = string
}

variable "state_region" {
  type = string
}

variable "identifier" {
  type = string
}

variable "instance_class" {
  type = string
}

variable "allocated_storage" {
  type = number
}

variable "database_name" {
  type = string
}

variable "master_username" {
  type = string
}

variable "security_group_ids" {
  type = list(string)
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "prod/network/terraform.tfstate"
    region = var.state_region
  }
}

module "postgres" {
  source = "../../../modules/rds"

  identifier            = var.identifier
  engine_version        = "16.3"
  instance_class        = var.instance_class
  allocated_storage     = var.allocated_storage
  database_name         = var.database_name
  master_username       = var.master_username
  private_subnet_ids    = values(data.terraform_remote_state.network.outputs.private_subnet_ids)
  security_group_ids    = var.security_group_ids
  multi_az              = true
  backup_retention_days = 14
  deletion_protection   = true
  apply_immediately     = false
  tags                  = { Environment = "prod" }
}

output "instance_arn" {
  value = module.postgres.instance_arn
}

output "address" {
  value = module.postgres.address
}

output "port" {
  value = module.postgres.port
}

output "master_secret_arn" {
  value = module.postgres.master_secret_arn
}
