output "ecr_repository_url" {
  value = aws_ecr_repository.shlink.repository_url
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  value = aws_ecs_service.shlink.name
}

output "alb_dns_name" {
  value = aws_lb.main.dns_name
}

output "alb_arn_suffix" {
  description = "Sufijo del ARN del ALB (dimension LoadBalancer de CloudWatch)"
  value       = aws_lb.main.arn_suffix
}

output "target_group_arn_suffix" {
  description = "Sufijo del ARN del target group (dimension TargetGroup de CloudWatch)"
  value       = aws_lb_target_group.shlink.arn_suffix
}

output "log_group_name" {
  description = "Log group de CloudWatch Logs del contenedor Shlink"
  value       = aws_cloudwatch_log_group.shlink.name
}

output "target_group_arn" {
  value = aws_lb_target_group.shlink.arn
}

output "initial_api_key_secret_arn" {
  value = aws_secretsmanager_secret.initial_api_key.arn
}
