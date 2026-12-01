state_bucket = "omnichat-terraform-state-placeholder"
state_region = "ap-southeast-1"

identifier        = "omnichat-prod-postgres"
instance_class    = "db.r6g.large"
allocated_storage = 100
database_name     = "omnichat"
master_username   = "omnichat_admin"

security_group_ids = ["sg-00000000000000004"]
