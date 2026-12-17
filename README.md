# docker-chs-development-secrets

Docker CHS Development, is a project that provides a Docker based solution for
users to spin up local instances of CHS micro-services for development/testing.

This project provides a method of publishing a central collection of secrets and
configuration to AWS Parameter Store, that will read and used to initialise the
local instances.

All data is stored/maintained in Vault, with this project then syncing that data
out into AWS Parameter Store. Whilst it is expected that there will only be a
single 'environment', the code has been written to support expansion if
necessary:

* `Roles`: environments are grouped under a given role allowing, for example,
  developers to work with a different set of values to testers. Currently only a
  single `developer` roles is configured
* `Environments`: an environment contains a single collection of secrets and
  configuration. Should there be a case where a subset of users within a given
  `role` need to initialise their local services with a different set of values,
  a new environment can be created and provisioned. Currently there is a single
  `devlocal` environment configured

**Note** Whilst functionality for growth has been included, the general
intention is to use this sparingly, and avoid the need to have multiple
environments together with the associated maintenance headache  

## Documentation

* [Common](./groups/common/README.md)
* [Sync Secrets](./groups/sync_secrets/README.md)
