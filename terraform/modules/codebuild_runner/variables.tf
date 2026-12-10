variable "image" {
  default     = "ghcr.io/ulfiac/terra-runner:1.2.3@sha256:a7a7f1b60fcb540aa146ad11515126e4abd36aff50ed33bb2d7f1e6094c2c77f"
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
