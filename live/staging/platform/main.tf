variable "cluster_name" {
  type    = string
  default = "omnichat-staging"
}

module "ecs_cluster" {
  source = "../../../modules/ecs-cluster"

  name = var.cluster_name
  tags = { Environment = "staging" }
}

output "cluster_arn" {
  value = module.ecs_cluster.cluster_arn
}

output "cluster_name" {
  value = module.ecs_cluster.cluster_name
}
