state_bucket = "omnichat-terraform-state-placeholder"
state_region = "ap-southeast-1"
dr_region    = "ap-northeast-1"

dr_terraform_role_arn = "arn:aws:iam::222222222222:role/terraform-prod"

dr_private_subnet_ids = [
  "subnet-00000000000000001",
  "subnet-00000000000000002",
]

dr_security_group_ids = [
  "sg-00000000000000009",
]
