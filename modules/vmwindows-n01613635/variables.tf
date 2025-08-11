variable "prefix" {
  type        = string
  description = "Prefix used for all resource naming"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group in which to deploy the VM"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID for NICs"
}

variable "boot_diagnostics_storage_uri" {
  type        = string
  description = "Storage account blob URI used for boot diagnostics"
}

variable "admin_username" {
  type        = string
  description = "Admin username for the VM"
}

variable "admin_password" {
  type        = string
  sensitive   = true
  description = "Admin password for the VM"
}

variable "vm_count" {
  type        = number
  default     = 1
  description = "Number of Windows VMs to create"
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
 
