variable "azs" {
  description = "The availability zones for the VPC"
  type        = list(string)
}

variable "log_bucket_arn" {
  description = "ARN of the S3 bucket to store logs"
  type        = string
}

variable "private_subnets" {
  description = "The private subnets for the VPC"
  type        = list(string)
}

variable "public_subnets" {
  description = "The public subnets for the VPC"
  type        = list(string)
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "name_prefix" {
  description = "The name prefix for the module's resources"
  type        = string
}
