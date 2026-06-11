output "aks_name" {
  value = module.aks.aks_name
}

output "acr_name" {
  value = module.acr.acr_name
}

output "keyvault_name" {
  value = module.keyvault.keyvault_name
}

output "workload_identity_client_id" {
  value = module.workload_identity.client_id
}