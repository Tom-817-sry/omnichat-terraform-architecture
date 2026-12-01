state_bucket = "omnichat-terraform-state-placeholder"
state_region = "ap-southeast-1"

identifier        = "omnichat-staging-postgres"
instance_class    = "db.t4g.small"
allocated_storage = 30
database_name     = "omnichat"
master_username   = "omnichat_admin"

security_group_ids = ["sg-00000000000000003"]

multi_az              = false
backup_retention_days = 3
deletion_protection   = false
