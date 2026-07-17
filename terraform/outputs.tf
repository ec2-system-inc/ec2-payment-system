output "aws_region" {
  description = "GitHub Actions variable AWS_REGION."
  value       = var.aws_region
}

output "ecr_repository" {
  description = "GitHub Actions variable ECR_REPOSITORY."
  value       = data.aws_ecr_repository.app.name
}

output "ecr_repository_url" {
  description = "Full ECR repository URL."
  value       = data.aws_ecr_repository.app.repository_url
}

output "ec2_instance_id" {
  description = "GitHub Actions variable EC2_INSTANCE_ID."
  value       = aws_instance.app.id
}

output "alb_dns_name" {
  description = "ALB DNS name."
  value       = aws_lb.app.dns_name
}

output "alb_listener_arn" {
  description = "GitHub Actions variable ALB_LISTENER_ARN."
  value       = var.certificate_arn == "" ? aws_lb_listener.http[0].arn : aws_lb_listener.https[0].arn
}

output "blue_target_group_arn" {
  description = "GitHub Actions variable BLUE_TARGET_GROUP_ARN."
  value       = aws_lb_target_group.blue.arn
}

output "green_target_group_arn" {
  description = "GitHub Actions variable GREEN_TARGET_GROUP_ARN."
  value       = aws_lb_target_group.green.arn
}

output "github_actions_role_arn" {
  description = "GitHub Actions AWS role ARN."
  value       = data.aws_iam_role.github_actions.arn
}

output "github_actions_variables" {
  description = "Values to register as GitHub Actions variables."
  value = {
    AWS_REGION             = var.aws_region
    ECR_REPOSITORY         = data.aws_ecr_repository.app.name
    EC2_INSTANCE_ID        = aws_instance.app.id
    ALB_LISTENER_ARN       = var.certificate_arn == "" ? aws_lb_listener.http[0].arn : aws_lb_listener.https[0].arn
    BLUE_TARGET_GROUP_ARN  = aws_lb_target_group.blue.arn
    GREEN_TARGET_GROUP_ARN = aws_lb_target_group.green.arn
  }
}
