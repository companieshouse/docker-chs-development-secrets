data "vault_kv_secrets_list" "secrets" {
  path = local.secrets_path
}

data "vault_generic_secret" "secret" {
  for_each = toset(local.secret_names)
  path     = "${local.secrets_path}/${each.value}"
}

data "aws_kms_alias" "kms" {
  name = "alias/docker-chs-development-secrets-${var.role}"
}
