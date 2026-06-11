resource "azurerm_user_assigned_identity" "this" {

  name                = var.managed_identity_name
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_federated_identity_credential" "this" {

  name = "fic-orders-api"

  resource_group_name = var.resource_group_name

  parent_id = azurerm_user_assigned_identity.this.id

  issuer = var.aks_oidc_issuer_url

  audience = [
    "api://AzureADTokenExchange"
  ]

  subject = "system:serviceaccount:northbay:northbay-app-sa"
}

resource "azurerm_role_assignment" "keyvault_secret_user" {

  scope = var.keyvault_id

  role_definition_name = "Key Vault Secrets User"

  principal_id = azurerm_user_assigned_identity.this.principal_id
}
