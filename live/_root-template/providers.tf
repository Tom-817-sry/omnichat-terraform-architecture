# Example scaffold. Each live root materializes this file with its own variable
# declarations. CI supplies credentials allowed to assume the target role.
provider "aws" {
  region = var.aws_region

  assume_role {
    role_arn = var.terraform_role_arn
  }

  default_tags {
    tags = local.common_tags
  }
}
