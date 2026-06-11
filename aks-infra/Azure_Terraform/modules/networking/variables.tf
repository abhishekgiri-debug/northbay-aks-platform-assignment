variable "resource_group_name" {
  description = "Resource Group Name"
  type        = string
}

variable "location" {
  description = "Azure Region"
  type        = string
}

variable "vnet_name" {
  description = "Virtual Network Name"
  type        = string
}

variable "vnet_address_space" {
  description = "VNet Address Space"
  type        = list(string)
}

variable "aks_subnet_prefix" {
  description = "AKS Subnet Prefix"
  type        = list(string)
}

variable "private_endpoint_subnet_prefix" {
  description = "Private Endpoint Subnet Prefix"
  type        = list(string)
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}
