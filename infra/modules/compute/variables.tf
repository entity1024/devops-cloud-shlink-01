variable "project_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "alb_security_group_id" {
  type = string
}

variable "app_security_group_id" {
  type = string
}

variable "container_image" {
  description = "TAG de la imagen de Shlink dentro del repositorio ECR (la URL del repo la aporta el modulo). Debe coincidir con el tag subido a ECR."
  type        = string
  default     = "5.1.9"
}

variable "db_host" {
  type = string
}

variable "db_port" {
  type    = number
  default = 5432
}

variable "db_name" {
  type = string
}

variable "db_user" {
  type = string
}

variable "database_password_secret_arn" {
  type = string
}
