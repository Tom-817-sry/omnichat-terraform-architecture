output "service_name" {
  value = module.omnichat.service_name
}

output "service_arn" {
  value = module.omnichat.service_arn
}

output "cluster_name" {
  value = data.terraform_remote_state.platform.outputs.cluster_name
}

output "task_definition_arn" {
  value = module.omnichat.task_definition_arn
}
