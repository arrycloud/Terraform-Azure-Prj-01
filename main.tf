locals {
  base_tags = merge(
    var.tags,
    {
      Environment = var.environment
      Project     = var.project
      ManagedBy   = "Terraform"
      Created     = timestamp()
    }
  )
}

module "rg" {
  source = "./modules/resource-group"
  name   = "${var.project}-${var.environment}-rg"
  location = var.location
  tags   = local.base_tags
}

module "network" {
  source              = "./modules/network"
  resource_group_name = module.rg.name
  location            = var.location
  vnet_cidr           = var.network_cidr
  subnet_cidrs        = var.subnet_cidrs
  tags                = local.base_tags
}

module "security" {
  source              = "./modules/security"
  resource_group_name = module.rg.name
  location            = var.location
  subnet_id           = module.network.subnet_ids["web"]
  allowed_ssh_ips     = var.allowed_ssh_ips
  tags                = local.base_tags
}

module "compute" {
  source               = "./modules/compute"
  resource_group_name  = module.rg.name
  location             = var.location
  subnet_id            = module.network.subnet_ids["web"]
  nsg_id               = module.security.nsg_id
  vm_size              = var.vm_size
  admin_username       = var.admin_username
  public_ip_allocation = var.environment == "prod" ? "Static" : "Dynamic"
  tags                 = local.base_tags
}
