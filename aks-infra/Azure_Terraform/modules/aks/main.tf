data "azurerm_client_config" "current" {}

resource "azurerm_kubernetes_cluster" "this" {

  name                = var.aks_name
  location            = var.location
  resource_group_name = var.resource_group_name

  dns_prefix = "aks"

  private_cluster_enabled = true

  private_dns_zone_id = var.private_dns_zone_id

  oidc_issuer_enabled = true

  workload_identity_enabled = true

  sku_tier = "Standard"

  identity {
    type = "SystemAssigned"
  }

  default_node_pool {

    name = "system"

    vm_size = "Standard_D4s_v5"

    node_count = 2

    vnet_subnet_id = var.aks_subnet_id

    orchestrator_version = null

  }

  network_profile {

    network_plugin = "azure"

    network_plugin_mode = "overlay"

    network_policy = "azure"

  }

  azure_active_directory_role_based_access_control {

    tenant_id = data.azurerm_client_config.current.tenant_id

    azure_rbac_enabled = true
  }


  tags = var.tags
}

resource "azurerm_role_assignment" "acr_pull" {

  scope = var.acr_id

  role_definition_name = "AcrPull"

  principal_id = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
}
