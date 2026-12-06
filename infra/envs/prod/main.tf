
module "network" {
  source = "../../modules/network"

  project_name         = "shlink"
  vpc_cidr             = "10.0.0.0/16"
  availability_zones   = ["us-east-2a", "us-east-2b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
  allowed_cidr         = var.allowed_cidr
}

module "database" {
  source = "../../modules/database"

  project_name               = "shlink"
  private_subnet_ids         = module.network.private_subnet_ids
  database_security_group_id = module.network.database_security_group_id
}

module "compute" {
  source = "../../modules/compute"

  project_name                 = "shlink"
  vpc_id                       = module.network.vpc_id
  public_subnet_ids            = module.network.public_subnet_ids
  private_subnet_ids           = module.network.private_subnet_ids
  alb_security_group_id        = module.network.alb_security_group_id
  app_security_group_id        = module.network.app_security_group_id
  container_image              = var.container_image
  db_host                      = module.database.database_address
  db_port                      = module.database.database_port
  db_name                      = module.database.database_name
  db_user                      = nonsensitive(module.database.database_username)
  database_password_secret_arn = module.database.database_password_secret_arn
}

module "observability" {
  source = "../../modules/observability"

  project_name            = "shlink"
  alb_arn_suffix          = module.compute.alb_arn_suffix
  target_group_arn_suffix = module.compute.target_group_arn_suffix
  ecs_cluster_name        = module.compute.ecs_cluster_name
  ecs_service_name        = module.compute.ecs_service_name
  log_group_name          = module.compute.log_group_name
  # El modulo database no expone el identifier; es "<project_name>-postgres".
  db_instance_identifier = "shlink-postgres"

  alert_email             = var.alert_email
  slo_availability_target = var.slo_availability_target
  slo_latency_p95_seconds = var.slo_latency_p95_seconds
  slo_window_days         = var.slo_window_days
}
