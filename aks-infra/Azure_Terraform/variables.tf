variable "location" {
  default = "uaenorth"
}

variable "resource_group_name" {
  default = "rg-aks-assignment-dev"
}

variable "vnet_name" {
  default = "vnet-aks-platform-dev"
}

variable "vnet_address_space" {
  default = ["10.10.0.0/16"]
}

variable "aks_subnet_prefix" {
  default = ["10.10.1.0/24"]
}

variable "private_endpoint_subnet_prefix" {
  default = ["10.10.2.0/24"]
}

variable "tags" {
  default = {
    Environment = "Dev"
    Project     = "AKS-Assignment"
  }
}
variable "acr_name" {
  default = "acraksassignment001"
}
variable "keyvault_name" {
  default = "kv-aks-assignment-001"
}

variable "aks_name" {
  default = "aks-assignment-dev"
}

variable "managed_identity_name" {
  default = "mi-orders-api"
}

variable "namespace" {
  default = "orders"
}

variable "service_account_name" {
  default = "orders-api-sa"
}
