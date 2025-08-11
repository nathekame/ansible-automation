variable "vm_ids" {
  type        = list(string)
  description = "List of VM resource IDs to attach data disks to (must be 4 VMs)"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name where the VMs exist"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "disk_size_gb" {
  type        = number
  default     = 10
  description = "Size of each data disk in GB"
}

variable "disk_sku" {
  type        = string
  default     = "Standard_LRS"
  description = "Storage SKU for the managed disk"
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

