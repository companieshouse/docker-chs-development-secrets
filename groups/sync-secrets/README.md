# Docker CHS Development Sync Secrets

This Terraform group will take a collection of Vault based secrets and sync them
out into AWS Parameter Store, to be pulled into a developer's locally deployed
Docker CHS Development system. This allows developers/testers to run local
copies of CHS micro-services on their own systems to aid development and
testing.

**NOTE** In a fresh deployment of this project, the `common` group should have
been deployed first, to ensure that the KMS resources that this grtoup depends
on, have been created.

## Vault Source Secrets

A collection of secrets is stored in Vault for each local environment. There
should only really be one environment in general, but the system is built to
support additional environments, should future requirements call for it.

All environments should be laid out in Vault using the following pattern:

```
applications/<aws_profile>/docker-chs-development/<role>/<environment>
```

`<environment>` needs to be unique across all environment names within
`<aws_profile>`, both in terms of environments used by Docker CHS Development,
but also more widely (i.e. 'cidev', 'phoenix', etc). This is due to the pattern
used for Parameter Store param names (see below).

The use of `<role>` allows for path hierarchies that support configuring a
single Vault policy to grant rights to secrets management for different teams
(e.g. developers versus testers). Currently, only a `developers` role has been
configured.

Under each `<environment>` should be one or more secrets (typically a 'global'
secret for common properties amongst multiple services, plus a secret for each
supported service). The code will then iterate over each and write an AWS
Parameter Store parameter out for each property contained within each secret.

## Parameter Store Params

The code will iterate over each secret within an environment and then each
property within each secret, writing a Parameter Store param using the following
naming pattern:

```
<Vault secret name>-<environment>/<Vault secret property name>
```

This matches the existing pattern used by the CHS ECS services.

## Pipeline Configuration

Within the Concourse `docker-chs-development-secrets` pipeline, Terraform
'plan'/'apply' jobs should be configured for each environment.

The `plan` job for a given environment can include a `set-terraform-variables`
task to provide optional configuration. This will only be necessary in the case
of additional roles being added to the project, or the project being deployed to
an account other than `development-eu-west-2`

Optional:
```
aws_profile=<AWS account and region> # Defaults to 'development-eu-west-2'
role=<e.g. 'developer' or 'tester'>  # Defaults to 'developer'
```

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
| <a name="module_secrets"></a> [secrets](#module\_secrets) | git@github.com:companieshouse/terraform-modules//aws/parameter-store | 1.0.463 |

## Resources

| Name | Type |
|------|------|
| [aws_kms_alias.kms](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/data-sources/kms_alias) | data source |
| [vault_generic_secret.secret](https://registry.terraform.io/providers/hashicorp/vault/5.14.0/docs/data-sources/generic_secret) | data source |
| [vault_kv_secrets_list.secrets](https://registry.terraform.io/providers/hashicorp/vault/5.14.0/docs/data-sources/kv_secrets_list) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_aws_profile"></a> [aws\_profile](#input\_aws\_profile) | The name of the AWS profile under which secrets are stored in Vault | `string` | `"development-eu-west-2"` | no |
| <a name="input_aws_region"></a> [aws\_region](#input\_aws\_region) | The region in which we are provisioning resourcess | `string` | `"eu-west-2"` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | The name of the local environment for which secrets data will be loaded into Parameter Store | `string` | n/a | yes |
| <a name="input_hashicorp_vault_password"></a> [hashicorp\_vault\_password](#input\_hashicorp\_vault\_password) | The password used when retrieving configuration from Hashicorp Vault | `string` | n/a | yes |
| <a name="input_hashicorp_vault_username"></a> [hashicorp\_vault\_username](#input\_hashicorp\_vault\_username) | The username used when retrieving configuration from Hashicorp Vault | `string` | n/a | yes |
| <a name="input_role"></a> [role](#input\_role) | The role under which, and for which, the environment is associated | `string` | `"developer"` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
