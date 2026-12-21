# catalog prod request. mysql plus a private endpoint in the platform subnet

locals {
  workload    = "catalog"
  environment = "prod"
}

module "resource_group" {
  source      = "../../../modules/resource_group"
  workload    = local.workload
  environment = local.environment
  location    = var.location
  owner       = var.owner
  cost_center = var.cost_center
}

module "mysql" {
  source                 = "../../../modules/mysql"
  workload               = local.workload
  environment            = local.environment
  location               = module.resource_group.location
  resource_group_name    = module.resource_group.name
  administrator_password = var.administrator_password
  owner                  = var.owner
  cost_center            = var.cost_center
}

module "private_endpoint" {
  source             = "../../../modules/private_endpoint"
  workload           = local.workload
  environment        = local.environment
  location           = module.resource_group.location
  resource_group_id  = module.resource_group.id
  subnet_id          = var.subnet_id
  target_resource_id = module.mysql.id
  subresource_names  = ["mysqlServer"]
  owner              = var.owner
  cost_center        = var.cost_center
}
