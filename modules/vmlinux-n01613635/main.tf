locals {
  linux_vms = {
    vm1 = { hostname = "vm1" }
    vm2 = { hostname = "vm2" }
    vm3 = { hostname = "vm3" }
  }

  tags = {
    assignment      = var.assignment
    name            = var.name
    expirationDate  = var.expirationDate
    environment     = var.environment
  }
}

resource "azurerm_availability_set" "linux_avset" {
  name                         = "${var.prefix}-linux-avset"
  location                     = var.location
  resource_group_name          = var.resource_group_name
  platform_fault_domain_count  = 2
  platform_update_domain_count = 2
  managed                      = true
  tags                         = local.tags
}

resource "azurerm_public_ip" "linux_pip" {
  for_each            = local.linux_vms
  name                = "${var.prefix}-${each.key}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  domain_name_label   = "${var.prefix}-${each.key}"
  sku                 = "Basic"
  tags                = local.tags
}

resource "azurerm_network_interface" "linux_nic" {
  for_each = local.linux_vms
  name                = "${var.prefix}-${each.key}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.linux_pip[each.key].id
  }

  tags = local.tags
}

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each              = local.linux_vms
  name                  = "${var.prefix}-${each.key}"
  resource_group_name   = var.resource_group_name
  location              = var.location
  size                  = "Standard_B1s"
  admin_username        = var.admin_username
  availability_set_id   = azurerm_availability_set.linux_avset.id
  network_interface_ids = [azurerm_network_interface.linux_nic[each.key].id]
  admin_password        = var.admin_password
  disable_password_authentication = false
  source_image_reference {
    publisher = "OpenLogic"
    offer     = "CentOS"
    sku       = "8_2"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = var.boot_diagnostics_storage_uri
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "${var.prefix}-${each.key}-osdisk"
  }

  tags = local.tags

  provisioner "remote-exec" {
    inline = ["hostname"]
    connection {
      type     = "ssh"
      user     = var.admin_username
      password = var.admin_password
      host     = azurerm_public_ip.linux_pip[each.key].ip_address
    }
  }
}


resource "azurerm_virtual_machine_extension" "network_watcher" {
  for_each            = azurerm_linux_virtual_machine.linux_vm
  name                = "NetworkWatcherAgent"
  virtual_machine_id  = each.value.id
  publisher           = "Microsoft.Azure.NetworkWatcher"
  type                = "NetworkWatcherAgentLinux"
  type_handler_version = "1.0"
  auto_upgrade_minor_version = true
}


resource "azurerm_virtual_machine_extension" "azure_monitor" {
  for_each            = azurerm_linux_virtual_machine.linux_vm
  name                = "AzureMonitorAgent"
  virtual_machine_id  = each.value.id
  publisher           = "Microsoft.Azure.Monitor"
  type                = "AzureMonitorLinuxAgent"
  type_handler_version = "1.0"
  auto_upgrade_minor_version = true
}

