
locals {
  tags = {
    assignment      = var.assignment
    name            = var.name
    expirationDate  = var.expirationDate
    environment     = var.environment
  }
}

resource "azurerm_public_ip" "lb_public_ip" {
  name                = "${var.prefix}-lb-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Basic"
  domain_name_label   = "${var.prefix}-lb"
  tags                = local.tags
}

resource "azurerm_lb" "linux_lb" {
  name                = "${var.prefix}-lb"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Basic"

  frontend_ip_configuration {
    name                 = "PublicLBFrontEnd"
    public_ip_address_id = azurerm_public_ip.lb_public_ip.id
  }

  tags = local.tags
}

resource "azurerm_lb_backend_address_pool" "backend_pool" {
  name                = "LinuxVMBackendPool"
  loadbalancer_id     = azurerm_lb.linux_lb.id
}

resource "azurerm_network_interface_backend_address_pool_association" "backend_pool_association" {
  for_each = var.nic_ids

  network_interface_id    = each.value
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend_pool.id
}

resource "azurerm_lb_rule" "http_rule" {
  name                           = "http-rule"
  loadbalancer_id                = azurerm_lb.linux_lb.id
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "PublicLBFrontEnd"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.backend_pool.id]
}

