output "aws_iam_role_github_plan_role_arn" {
  value       = aws_iam_role.github_plan_role.arn
  description = "The ARN of the GitHub plan role"
}