variable "private_subnet_ids" {
  description = "The IDs of the private subnets in the VPC"
  type        = set(string)
}

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}
