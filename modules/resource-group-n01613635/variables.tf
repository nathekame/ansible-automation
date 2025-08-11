variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
  default     = "n01613635-rg"
}

variable "location" {
  type        = string
  description = "Azure region to deploy resources"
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

