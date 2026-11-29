variable "image" {
  default     = "ghcr.io/ulfiac/terra-runner:1.2.2@sha256:da3bec9a841f7153801933024133c1df8504ddbace240a57fe1577bbe8ee5ea0"
  description = "The Docker image used by the CodeBuild runner"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs"
  type        = list(string)
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}
