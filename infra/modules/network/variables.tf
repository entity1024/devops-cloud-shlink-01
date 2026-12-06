variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
}

variable "vpc_cidr" {
  description = "Rango CIDR de la VPC"
  type        = string
}

variable "availability_zones" {
  description = "Zonas de disponibilidad"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "CIDR de subnets públicas"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR de subnets privadas"
  type        = list(string)
}

variable "allowed_cidr" {
  description = "CIDR con acceso HTTP (80) al ALB. Por defecto abierto a Internet; restringelo a tu IP (ej. 203.0.113.10/32)."
  type        = string
  default     = "0.0.0.0/0"
}
