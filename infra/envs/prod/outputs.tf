output "vpc_id" {
  value = module.network.vpc_id
}

output "alb_dns_name" {
  value = module.compute.alb_dns_name
}

output "ecr_repository_url" {
  value = module.compute.ecr_repository_url
}

output "ecs_cluster_name" {
  value = module.compute.ecs_cluster_name
}

output "ecs_service_name" {
  value = module.compute.ecs_service_name
}

output "initial_api_key_secret_arn" {
  value = module.compute.initial_api_key_secret_arn
}

output "dashboard_url" {
  value = module.observability.dashboard_url
}

output "alerts_sns_topic_arn" {
  value = module.observability.sns_topic_arn
}

output "alarm_names" {
  value = module.observability.alarm_names
}

output "database_endpoint" {
  value = module.database.database_endpoint
}
