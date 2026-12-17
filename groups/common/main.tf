terraform {
  required_version = ">= 1.14.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "5.14.0"
    }
  }
  backend "s3" {}
}

provider "aws" {
  region = var.aws_region
}

module "developer_kms_key" {
  source = "git@github.com:companieshouse/terraform-modules//aws/kms?ref=1.0.463"

  description         = "KMS key used to secure Parameter Store params, holding Docker CHS Environment developer local emvironment variable secrets"
  enable_key_rotation = false
  kms_key_alias       = "docker-chs-development-secrets-developer"
  kmsuser_principals  = local.developer_sso_role_names
  tags                = local.tags
}
