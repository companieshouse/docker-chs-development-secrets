locals {

  secrets_path = "applications/${var.aws_profile}/docker-chs-development/${var.role}/${var.environment}"
  secret_names = nonsensitive(data.vault_kv_secrets_list.secrets.names)
  secret_data  = { for secret_name in local.secret_names : secret_name => data.vault_generic_secret.secret[secret_name].data }

  tags = {
    "iac:source-code-url" = "https://github.com/companieshouse/docker-chs-development-secrets"
    "owner:iam"           = "Platform"
    "service:environment" = var.environment
    "service:name"        = "docker-chs-development-secrets"
  }

}
