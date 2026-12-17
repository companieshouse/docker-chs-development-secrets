# Docker CHS Development Common

This Terraform group is responsible for creating the common, shared resources
that the `sync-secrets` group depends on. Currently, that is one or more shared
KMS keys, that are used for securing the Parameter Store params that the
`sync-secrets` group generates.

## Configuration

`sync-secrets` is organised to group collections of secrets under an,
`environment`, with environments further grouped under a `role`, allowing for
Vault policies granting maintenance permissions to a given `role`, for all
secrets, in all environments grouped under that `role`.

Presently there is just a single `developer` role, with the possibility that a
`tester` role may be added in the future.

AWS Parameter Store params grouped under a given role, are all encrypted using a
KMS key shared by that role. The KMS Terraform module used to manage these keys,
accepts a `kmsuser_principals` property, allowing key usage to be granted to one
or more IAM identities. We grant access to the key, via the SSO permissions set
IAM role that is associated with the AWS profile, users of a given Docker CHS
Development role use to access AWS.

To configure which IAM roles should have access to a given key, under:

```
applications/<aws_profile>/docker-chs-development-secrets/common
```

there is an `sso_role_patterns` property, which defines a collection of patterns,
per Docker CHS Development role. e.g.:

```
{
  "sso_role_patterns": {
    "developer": [
      "<some role name pattern>"
    ]
  }
}
```

## Future Growth

If more role's are required in the future (specifically a `tester` role):

* the `sso_role_patterns` property in Vault should be updated to add the new
  role structure
* the `developer_sso_roles` `aws_iam_roles` data source should be duplcated and
  updated
* two properties should be added for the role to `locals`, mirroring
  `developer_sso_role_patterns` & `developer_sso_role_names`
* the existing `developer_kms_key` module should be duplicated and updated. Take
  care to update the `description`, `kms_key_alias` and `kmsuser_principals`,
  ensuring the role name is replaced appropriately

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.14.0, < 2.0.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | 6.75.0 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | 5.14.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.75.0 |
| <a name="provider_vault"></a> [vault](#provider\_vault) | 5.14.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_developer_kms_key"></a> [developer\_kms\_key](#module\_developer\_kms\_key) | git@github.com:companieshouse/terraform-modules//aws/kms | 1.0.463 |

## Resources

| Name | Type |
|------|------|
| [aws_iam_roles.developer_sso_roles](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/data-sources/iam_roles) | data source |
| [vault_generic_secret.common](https://registry.terraform.io/providers/hashicorp/vault/5.14.0/docs/data-sources/generic_secret) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_aws_profile"></a> [aws\_profile](#input\_aws\_profile) | The name of the AWS profile under which secrets are stored in Vault | `string` | `"development-eu-west-2"` | no |
| <a name="input_aws_region"></a> [aws\_region](#input\_aws\_region) | The region in which we are provisioning resourcess | `string` | `"eu-west-2"` | no |
| <a name="input_hashicorp_vault_password"></a> [hashicorp\_vault\_password](#input\_hashicorp\_vault\_password) | The password used when retrieving configuration from Hashicorp Vault | `string` | n/a | yes |
| <a name="input_hashicorp_vault_username"></a> [hashicorp\_vault\_username](#input\_hashicorp\_vault\_username) | The username used when retrieving configuration from Hashicorp Vault | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
