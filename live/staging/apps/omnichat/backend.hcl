bucket       = "omnichat-terraform-state-placeholder"
key          = "staging/apps/omnichat/terraform.tfstate"
region       = "ap-southeast-1"
encrypt      = true
dynamodb_table = "omnichat-terraform-locks"
