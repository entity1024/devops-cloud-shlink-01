variable "project_name" {
  description = "Prefijo de nombres (ej. shlink)"
  type        = string
}

# ---------------------------------------------------------------- Entradas de otros modulos
variable "alb_arn_suffix" {
  description = "arn_suffix del ALB (dimension LoadBalancer)"
  type        = string
}

variable "target_group_arn_suffix" {
  description = "arn_suffix del target group (dimension TargetGroup)"
  type        = string
}

variable "ecs_cluster_name" {
  description = "Nombre del cluster ECS (dimension ClusterName)"
  type        = string
}

variable "ecs_service_name" {
  description = "Nombre del servicio ECS (dimension ServiceName)"
  type        = string
}

variable "db_instance_identifier" {
  description = "Identificador de la instancia RDS (dimension DBInstanceIdentifier)"
  type        = string
}

variable "log_group_name" {
  description = "Log group de CloudWatch Logs de Shlink (ya existe, lo crea el modulo compute)"
  type        = string
}

# ---------------------------------------------------------------- Alertas
variable "alert_email" {
  description = "Email que recibe las alertas. Si esta vacio NO se crea la suscripcion (el topic SNS si). La suscripcion requiere confirmar el email recibido."
  type        = string
  default     = ""

  validation {
    condition     = var.alert_email == "" || can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alert_email))
    error_message = "alert_email debe estar vacio o ser un email valido."
  }
}

# ---------------------------------------------------------------- SLOs
# SLI = indicador medido; SLO = objetivo sobre el SLI en una ventana;
# error budget = 100% - SLO (lo que se puede fallar sin incumplir el objetivo).
variable "slo_availability_target" {
  description = <<-EOT
    SLO 1 (disponibilidad). SLI: % de peticiones NO fallidas =
    100 * (1 - HTTPCode_Target_5XX_Count / RequestCount) en el target group.
    Objetivo en %. Error budget = 100 - objetivo (0.5% con 99.5). La alarma salta si la
    tasa de 5xx en la ventana corta supera ese presupuesto.
  EOT
  type        = number
  default     = 99.5

  validation {
    condition     = var.slo_availability_target > 50 && var.slo_availability_target < 100
    error_message = "slo_availability_target debe estar entre 50 y 100 (exclusivo)."
  }
}

variable "slo_latency_p95_seconds" {
  description = <<-EOT
    SLO 2 (latencia). SLI: p95 de TargetResponseTime (segundos) medido por el ALB.
    Objetivo: p95 <= este valor. La redireccion de Shlink es una consulta a BD + 301,
    por eso 0.5 s es un default razonable.
  EOT
  type        = number
  default     = 0.5
}

variable "slo_window_days" {
  description = "Ventana de evaluacion del SLO (informativa: se documenta y se muestra en el dashboard; las alarmas usan ventanas cortas)."
  type        = number
  default     = 30
}

variable "alarm_period_seconds" {
  description = "Periodo (s) de cada punto evaluado por las alarmas (multiplo de 60)."
  type        = number
  default     = 300
}

variable "alarm_evaluation_periods" {
  description = "Periodos evaluados por alarma de SLO"
  type        = number
  default     = 2
}

variable "alarm_datapoints_to_alarm" {
  description = "Cuantos de los periodos evaluados deben incumplir para alarmar"
  type        = number
  default     = 2
}

variable "alarm_min_requests" {
  description = "Minimo de peticiones por periodo para evaluar la tasa de errores (evita falsos positivos con trafico casi nulo: 1 error de 2 peticiones = 50%)."
  type        = number
  default     = 10
}
