variable "image" {
  default     = "ghcr.io/ulfiac/terra-runner:1.2.2@sha256:e7f67b9188b637cba858f18ce070fc1a1cc4d96b41ae6c78ca260b32251da825"
  description = "The Docker image used by the CodeBuild runner"
  type        = string
}

variable "private_subnet_ids" {
  description = "The IDs of the private subnets in the VPC"
  type        = set(string)
}

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}
