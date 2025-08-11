variable "prefix" {
  type        = string
  description = "Name prefix for resources"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "nic_ids" {
  type        = map(string)
  description = "Map of NIC IDs from Linux VMs (key = vm name, value = NIC ID)"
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


