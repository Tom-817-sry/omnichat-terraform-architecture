provider "aws" {
  region = var.aws_region

  assume_role {
    role_arn = var.internal_terraform_role_arn
  }
}

provider "aws" {
  alias  = "dev"
  region = var.aws_region

  assume_role {
    role_arn = var.dev_terraform_role_arn
  }
}

provider "aws" {
  alias  = "staging"
  region = var.aws_region

  assume_role {
    role_arn = var.staging_terraform_role_arn
  }
}

provider "aws" {
  alias  = "prod"
  region = var.aws_region

  assume_role {
    role_arn = var.prod_terraform_role_arn
  }
}
