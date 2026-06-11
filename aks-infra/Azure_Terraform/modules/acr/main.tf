resource "azurerm_container_registry" "this" {

  name                = var.acr_name
  resource_group_name = var.resource_group_name
  location            = var.location

  sku = "Premium"

  admin_enabled = false

  public_network_access_enabled = false
}

resource "azurerm_private_endpoint" "acr" {

  name                = "pe-acr"
  location            = var.location
  resource_group_name = var.resource_group_name

  subnet_id = var.subnet_id

  private_service_connection {
    name                           = "acr-connection"
    private_connection_resource_id = azurerm_container_registry.this.id

    subresource_names = [
      "registry"
    ]

    is_manual_connection = false
  }

  private_dns_zone_group {
    name = "acr-dns-zone-group"

    private_dns_zone_ids = [
      var.private_dns_zone_id
    ]

  }
}
