variable "image" {
  default     = "ghcr.io/ulfiac/terra-runner:1.2.3@sha256:b72788ad9431550816a5771c81920078bb75b065ebcaab384785f4944feee3cc"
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
