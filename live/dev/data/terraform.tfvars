state_bucket = "omnichat-terraform-state-placeholder"
state_region = "ap-southeast-1"

identifier        = "omnichat-dev-postgres"
instance_class    = "db.t4g.micro"
allocated_storage = 20
database_name     = "omnichat"
master_username   = "omnichat_admin"

security_group_ids = ["sg-00000000000000002"]

multi_az              = false
backup_retention_days = 1
deletion_protection   = false
