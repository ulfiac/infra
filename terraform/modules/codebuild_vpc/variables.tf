variable "azs" {
  description = "The availability zones for the VPC"
  type        = list(string)
}

variable "log_bucket_arn" {
  description = "ARN of the S3 bucket to store logs"
  type        = string
}

variable "name_prefix" {
  default     = "codebuild-runner"
  description = "The name prefix for the module's resources"
  type        = string
}

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}
