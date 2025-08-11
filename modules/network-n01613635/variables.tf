variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
  default     = "n01613635-vnet"
}
variable "vnet_address_space" {
  description = "Address space for the Virtual Network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "Name of Subnet"
  type        = string
  default     = "n01613635-subnet"
}

variable "subnet_prefix" {
  description = "Address space for Subnet"
  type        = string
  default     = "10.0.0.0/24"
}

variable "nsg_name" {
  description = "Name of Network Security Group"
  type        = string
  default     = "network-nsg"
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
  default     = "n01613635-network-rg"
}

variable "location" {
  description = "Azure region to deploy all resources"
  type        = string
  default     = "East US"
}

variable "environment" {
  type        = string
  description = "Deployment environment"
}

variable "name" {
  type        = string
  description = "Owner of the infrastructure"
}

variable "assignment" {
  type        = string
  description = "Project name or ID"
}

variable "expirationDate" {
  type   = string
  description = "Expiration Date of Project"
} 
