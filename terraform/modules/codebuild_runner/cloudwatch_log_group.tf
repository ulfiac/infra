resource "aws_cloudwatch_log_group" "runner" {
  name              = "/aws/codebuild/${local.name_codebuild_project}"
  retention_in_days = 7
}
