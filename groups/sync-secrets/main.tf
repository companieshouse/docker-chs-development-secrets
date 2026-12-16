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

module "kms_key" {
  source = "git@github.com:companieshouse/terraform-modules//aws/kms?ref=1.0.463"

  description         = "KMS key used to secure Parameter Store params, holding Docker CHS Environment local emvironment variable secrets"
  enable_key_rotation = false
  kms_key_alias       = "docker-chs-development-secrets"
  tags                = local.tags
}

module "secrets" {
  for_each = local.secret_data
  source   = "git@github.com:companieshouse/terraform-modules//aws/parameter-store?ref=1.0.463"

  kms_key_id  = module.kms_key.key_id
  name_prefix = "${each.key}-${var.environment}"
  secrets     = nonsensitive(each.value)
}
