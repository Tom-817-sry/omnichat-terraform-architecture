bucket       = "omnichat-terraform-state-placeholder"
key          = "prod/observability/terraform.tfstate"
region       = "ap-southeast-1"
encrypt      = true
dynamodb_table = "omnichat-terraform-locks"
