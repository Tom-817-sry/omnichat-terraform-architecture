variable "state_bucket" {
  type = string
}

variable "state_region" {
  type = string
}

variable "dr_region" {
  type = string
}

variable "dr_terraform_role_arn" {
  type = string
}

variable "dr_private_subnet_ids" {
  type = list(string)
}

variable "dr_security_group_ids" {
  type = list(string)
}

data "terraform_remote_state" "primary_database" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "prod/data/terraform.tfstate"
    region = var.state_region
  }
}

resource "aws_db_subnet_group" "dr" {
  provider = aws.dr

  name       = "omnichat-prod-dr"
  subnet_ids = var.dr_private_subnet_ids
  tags       = { Environment = "prod-dr" }
}

resource "aws_db_instance" "replica" {
  provider = aws.dr

  identifier             = "omnichat-prod-dr-replica"
  replicate_source_db    = data.terraform_remote_state.primary_database.outputs.instance_arn
  instance_class         = "db.r6g.large"
  db_subnet_group_name   = aws_db_subnet_group.dr.name
  vpc_security_group_ids = var.dr_security_group_ids
  storage_encrypted      = true
  publicly_accessible    = false
  apply_immediately      = false

  # Engine-specific cross-region replica options must be verified before use.
  tags = { Environment = "prod-dr" }
}

output "replica_arn" {
  value = aws_db_instance.replica.arn
}
