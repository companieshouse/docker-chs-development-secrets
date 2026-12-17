locals {

  configuration_data = data.vault_generic_secret.common.data
  sso_role_patterns  = jsondecode(nonsensitive(local.configuration_data.sso_role_patterns))

  developer_sso_role_patterns = lookup(local.sso_role_patterns, "developer", [])
  developer_sso_role_names = [
    for arn in flatten(values(data.aws_iam_roles.developer_sso_roles).*.arns) :
    element(split(":", arn), -1)
  ]

  tags = {
    "iac:source-code-url" = "https://github.com/companieshouse/docker-chs-development-secrets"
    "owner:iam"           = "Platform"
    "service:name"        = "docker-chs-development-secrets"
  }

}
