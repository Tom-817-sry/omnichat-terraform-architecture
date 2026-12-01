variable "repository_names" {
  type = set(string)
}

variable "consumer_principal_arns" {
  type = list(string)
}

module "ecr" {
  source = "../../../modules/ecr"

  repository_names        = var.repository_names
  consumer_principal_arns = var.consumer_principal_arns
  tags                    = { Environment = "internal" }
}

output "repository_arns" {
  value = module.ecr.repository_arns
}

output "repository_urls" {
  value = module.ecr.repository_urls
}
