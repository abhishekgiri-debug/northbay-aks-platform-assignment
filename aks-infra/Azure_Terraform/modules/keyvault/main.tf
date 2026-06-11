data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "this" {

  name                = var.keyvault_name
  location            = var.location
  resource_group_name = var.resource_group_name

  tenant_id = data.azurerm_client_config.current.tenant_id

  sku_name = "standard"

  rbac_authorization_enabled = true

  public_network_access_enabled = false

  purge_protection_enabled = true

  soft_delete_retention_days = 90
}

resource "azurerm_private_endpoint" "kv" {

  name                = "pe-keyvault"
  location            = var.location
  resource_group_name = var.resource_group_name

  subnet_id = var.subnet_id

  private_service_connection {

    name                           = "kv-connection"
    private_connection_resource_id = azurerm_key_vault.this.id

    subresource_names = [
      "vault"
    ]

    is_manual_connection = false

  }

  private_dns_zone_group {

    name = "keyvault-dns-zone-group"

    private_dns_zone_ids = [
      var.private_dns_zone_id
    ]

  }
}
