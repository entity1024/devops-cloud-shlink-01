variable "container_image" {
  description = <<-EOT
    TAG de la imagen de Shlink en ECR (mismo tag que compose/docker-compose.yml: shlinkio/shlink:5.1.9).
    La URL del repo la aporta el modulo compute.
    El apply se hace en DOS FASES porque la task definition necesita que la imagen exista en ECR:
      1) terraform apply -target=module.compute.aws_ecr_repository.shlink
      2) docker pull/tag/push de shlinkio/shlink:5.1.9 a <ecr_repository_url>:5.1.9
      3) terraform apply (completo)
  EOT
  type        = string
  default     = "5.1.9"
}

variable "allowed_cidr" {
  description = "CIDR con acceso HTTP al ALB. Restringelo a tu IP (ej. 203.0.113.10/32)."
  type        = string
  default     = "0.0.0.0/0"
}
