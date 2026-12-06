variable "project_name" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "database_security_group_id" {
  type = string
}

variable "engine_version" {
  description = "Version de PostgreSQL en RDS. Mismo major que compose/docker-compose.yml (postgres:16.16); con solo el major AWS elige la menor disponible."
  type        = string
  default     = "16"
}
