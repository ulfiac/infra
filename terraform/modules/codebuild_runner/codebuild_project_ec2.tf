resource "aws_codebuild_project" "runner" {
  name         = local.name_codebuild_project
  service_role = aws_iam_role.runner_service_role.arn

  artifacts {
    type = "NO_ARTIFACTS"
  }

  environment {
    compute_type = "BUILD_GENERAL1_MEDIUM" # 8 GiB memory / 4 vCPUs / 128 GB disk space
    host_kernel  = "LINUX_KERNEL_6"        # kernel-6, Amazon Linux 2023
    image        = var.image
    type         = "ARM_CONTAINER"

    environment_variable {
      name  = "DOTNET_SYSTEM_GLOBALIZATION_INVARIANT"
      value = "1"
    }
  }

  source {
    type     = "GITHUB"
    location = "https://github.com/ulfiac/infra.git"

    auth {
      type     = "CODECONNECTIONS"
      resource = data.aws_codestarconnections_connection.github.arn
    }
  }

  vpc_config {
    vpc_id             = var.vpc_id
    security_group_ids = [aws_security_group.runner.id]
    subnets            = var.private_subnet_ids
  }

  lifecycle {
    precondition {
      condition     = one(data.aws_codestarconnections_connection.github[*].connection_status) == "AVAILABLE"
      error_message = "GitHub connection ${data.aws_codestarconnections_connection.github.arn} is ${coalesce(one(data.aws_codestarconnections_connection.github[*].connection_status), "not checked")}, not AVAILABLE; complete the pending authorization in the AWS console."
    }
  }

  depends_on = [
    aws_cloudwatch_log_group.runner,
    aws_iam_role_policy_attachment.runner_service_role,
    aws_iam_role_policy_attachment.runner_service_role_ecr,
    aws_iam_role_policy_attachment.runner_service_role_eks,
    aws_iam_role_policy_attachment.runner_service_role_terraform_state,
    aws_vpc_security_group_egress_rule.runner_egress,
  ]
}

resource "aws_codebuild_webhook" "runner" {
  project_name = aws_codebuild_project.runner.name
  build_type   = "BUILD"

  filter_group {
    filter {
      type    = "EVENT"
      pattern = "WORKFLOW_JOB_QUEUED"
    }
  }
}
