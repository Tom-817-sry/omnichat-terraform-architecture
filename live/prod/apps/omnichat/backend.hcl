bucket       = "omnichat-terraform-state-placeholder"
key          = "prod/apps/omnichat/terraform.tfstate"
region       = "ap-southeast-1"
encrypt      = true
dynamodb_table = "omnichat-terraform-locks"
