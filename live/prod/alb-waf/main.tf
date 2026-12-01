variable "state_bucket" {
  type = string
}

variable "state_region" {
  type = string
}

variable "certificate_arn" {
  type = string
}

variable "alb_security_group_ids" {
  type = list(string)
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "prod/network/terraform.tfstate"
    region = var.state_region
  }
}

module "alb_waf" {
  source = "../../../modules/alb-waf"

  name               = "omnichat-prod"
  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  public_subnet_ids  = values(data.terraform_remote_state.network.outputs.public_subnet_ids)
  security_group_ids = var.alb_security_group_ids
  certificate_arn    = var.certificate_arn
  tags               = { Environment = "prod" }
}

output "alb_arn" {
  value = module.alb_waf.alb_arn
}

output "https_listener_arn" {
  value = module.alb_waf.https_listener_arn
}

output "waf_web_acl_arn" {
  value = module.alb_waf.waf_web_acl_arn
}
