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
