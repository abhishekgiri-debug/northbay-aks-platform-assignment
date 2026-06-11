module "resource_group" {

  source = "./modules/resource_group"

  resource_group_name = var.resource_group_name

  location = var.location

  tags = var.tags
}


module "networking" {
  source = "./modules/networking"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  vnet_name                      = var.vnet_name
  vnet_address_space             = var.vnet_address_space
  aks_subnet_prefix              = var.aks_subnet_prefix
  private_endpoint_subnet_prefix = var.private_endpoint_subnet_prefix

  tags = var.tags
}

module "dns" {
  source = "./modules/dns"

  resource_group_name = module.resource_group.resource_group_name

  vnet_id = module.networking.vnet_id
}
module "acr" {
  source = "./modules/acr"

  resource_group_name = module.resource_group.resource_group_name

  location = var.location

  acr_name = var.acr_name

  subnet_id = module.networking.private_endpoint_subnet_id

  private_dns_zone_id = module.dns.acr_private_dns_zone_id
}

module "keyvault" {

  source = "./modules/keyvault"

  resource_group_name = module.resource_group.resource_group_name

  location = var.location

  keyvault_name = var.keyvault_name

  subnet_id = module.networking.private_endpoint_subnet_id

  private_dns_zone_id = module.dns.keyvault_private_dns_zone_id
}

module "aks" {

  source = "./modules/aks"

  resource_group_name = module.resource_group.resource_group_name

  location = var.location

  aks_name = var.aks_name

  aks_subnet_id = module.networking.aks_subnet_id

  acr_id = module.acr.acr_id

  private_dns_zone_id = module.dns.aks_private_dns_zone_id

  tags = var.tags
}

module "workload_identity" {

  source = "./modules/workload_identity"

  resource_group_name = module.resource_group.resource_group_name

  location = var.location

  aks_oidc_issuer_url = module.aks.oidc_issuer_url

  keyvault_id = module.keyvault.keyvault_id

  managed_identity_name = var.managed_identity_name

  namespace = var.namespace

  service_account_name = var.service_account_name
}
