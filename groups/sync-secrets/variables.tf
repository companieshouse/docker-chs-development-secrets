variable "aws_profile" {
  default     = "development-eu-west-2"
  description = "The name of the AWS profile under which secrets are stored in Vault"
  type        = string
}

variable "aws_region" {
  default     = "eu-west-2"
  description = "The region in which we are provisioning resourcess"
  type        = string
}

variable "environment" {
  description = "The name of the local environment for which secrets data will be loaded into Parameter Store"
  type        = string
}

variable "role" {
  default     = "developer"
  description = "The role under which, and for which, the environment is associated"
  type        = string

  validation {
    condition     = contains(["developer", "tester"], var.role)
    error_message = "Role must be one of 'developer' or 'tester'"
  }
}
