variable "cluster_admin_role_arns" {
  default     = []
  description = "The ARNs of the IAM roles that should have cluster admin privileges"
  type        = set(string)

  validation {
    condition     = alltrue([for arn in var.cluster_admin_role_arns : can(regex("^arn:aws(-us-gov|-cn)?:iam::[0-9]{12}:role/[\\w+=,.@/-]+$", arn))])
    error_message = "Each cluster_admin_role_arns entry must be a valid IAM role ARN (e.g., arn:aws:iam::123456789012:role/admin)."
  }
}

variable "cluster_admin_role_names" {
  default     = []
  description = "The names of the IAM roles that should have cluster admin privileges"
  type        = set(string)
}

variable "eks_cluster_name" {
  description = "The name of the EKS cluster"
  type        = string

  validation {
    condition     = length(var.eks_cluster_name) <= 20
    error_message = "The EKS cluster name must not be more than 20 characters"
  }
}

variable "eks_runner_security_group_id" {
  description = "The security group ID for the EKS runner"
  type        = string

  validation {
    condition     = can(regex("^sg-([0-9a-f]{8}|[0-9a-f]{17})$", var.eks_runner_security_group_id))
    error_message = "The security_group_id must start with 'sg-' followed by 8 or 17 lowercase hexadecimal characters."
  }
}

variable "private_subnet_ids" {
  description = "The IDs of the private subnets for the EKS cluster"
  type        = set(string)

  validation {
    condition = alltrue([
      for id in var.private_subnet_ids : can(regex("^subnet-([0-9a-f]{8}|[0-9a-f]{17})$", id))
    ])
    error_message = "Every item in private_subnet_ids must start with 'subnet-' followed by 8 or 17 lowercase hexadecimal characters."
  }
}

variable "verbose" {
  default     = false
  description = "Enable verbose output"
  type        = bool
}

variable "versions" {
  default     = {}
  description = "The versions of various EKS components"
  type        = map(string)

  # Clusters older than 1.28 do not envelope encrypt Kubernetes API data by default
  # https://docs.aws.amazon.com/eks/latest/userguide/envelope-encryption.html
  validation {
    condition = !contains(keys(var.versions), "eks_cluster") || try(
      tonumber(regex("^1\\.(\\d+)$", var.versions["eks_cluster"])[0]) >= 28,
      false
    )
    error_message = "If versions[\"eks_cluster\"] is pinned, it must be in the form \"1.NN\" and be 1.28 or newer."
  }
}

variable "vpc_id" {
  description = "The ID of the VPC for the EKS cluster"
  type        = string

  validation {
    condition     = can(regex("^vpc-([0-9a-f]{8}|[0-9a-f]{17})$", var.vpc_id))
    error_message = "The VPC ID must start with 'vpc-' followed by 8 or 17 lowercase hexadecimal characters."
  }
}
