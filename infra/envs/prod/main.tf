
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

  depends_on = [module.network, module.database]
}
