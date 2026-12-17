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

module "secrets" {
  for_each = local.secret_data
  source   = "git@github.com:companieshouse/terraform-modules//aws/parameter-store?ref=1.0.463"

  kms_key_id  = data.aws_kms_alias.kms.target_key_arn
  name_prefix = "${each.key}-${var.environment}"
  secrets     = nonsensitive(each.value)
}
