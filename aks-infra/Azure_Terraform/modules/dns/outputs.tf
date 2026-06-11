output "acr_private_dns_zone_id" {
  value = azurerm_private_dns_zone.acr.id
}

output "keyvault_private_dns_zone_id" {
  value = azurerm_private_dns_zone.keyvault.id
}

output "aks_private_dns_zone_id" {
  value = azurerm_private_dns_zone.aks.id
}
