output "database_endpoint" {
  description = "Endpoint host:port"
  value       = aws_db_instance.main.endpoint
}

output "database_address" {
  description = "Hostname de la BD (sin puerto)"
  value       = aws_db_instance.main.address
}

output "database_port" {
  value = aws_db_instance.main.port
}

output "database_name" {
  value = aws_db_instance.main.db_name
}

output "database_username" {
  value     = aws_db_instance.main.username
  sensitive = true
}

output "database_password_secret_arn" {
  value = aws_secretsmanager_secret.database_password.arn
}
