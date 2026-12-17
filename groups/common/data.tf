data "vault_generic_secret" "common" {
  path = "applications/${var.aws_profile}/docker-chs-development/common"
}

data "aws_iam_roles" "developer_sso_roles" {
  for_each = toset(local.developer_sso_role_patterns)

  name_regex  = each.value
  path_prefix = "/aws-reserved/sso.amazonaws.com/"
}

