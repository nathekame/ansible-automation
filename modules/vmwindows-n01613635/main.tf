locals {
  tags = {
    assignment      = var.assignment
    name            = var.name
    expirationDate  = var.expirationDate
    environment     = var.environment
  }
}

resource "azurerm_availability_set" "windows_avset" {
  name                         = "${var.prefix}-win-avset"
  location                     = var.location
  resource_group_name          = var.resource_group_name
  platform_fault_domain_count  = 2
  platform_update_domain_count = 2
  managed                      = true
  tags                         = local.tags
}

resource "azurerm_public_ip" "windows_pip" {
  count               = var.vm_count
  name                = "${var.prefix}-win-${count.index}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  domain_name_label   = "${var.prefix}-win-${count.index}"
  sku                 = "Basic"
  tags                = local.tags
}

resource "azurerm_network_interface" "windows_nic" {
  count               = var.vm_count
  name                = "${var.prefix}-win-${count.index}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.windows_pip[count.index].id
  }

  tags = local.tags
}

resource "azurerm_windows_virtual_machine" "windows_vm" {
  count                 = var.vm_count
  name                  = "${var.prefix}-win-${count.index}"
  resource_group_name   = var.resource_group_name
  location              = var.location
  size                  = "Standard_B2s"
  admin_username        = var.admin_username
  admin_password        = var.admin_password
  network_interface_ids = [azurerm_network_interface.windows_nic[count.index].id]
  availability_set_id   = azurerm_availability_set.windows_avset.id

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "${var.prefix}-win-${count.index}-osdisk"
  }

  boot_diagnostics {
    storage_account_uri = var.boot_diagnostics_storage_uri
  }

  tags = local.tags
}

resource "azurerm_virtual_machine_extension" "antimalware" {
  count               = var.vm_count
  name                = "IaaSAntimalware"
  virtual_machine_id  = azurerm_windows_virtual_machine.windows_vm[count.index].id
  publisher           = "Microsoft.Azure.Security"
  type                = "IaaSAntimalware"
  type_handler_version = "1.5"
  auto_upgrade_minor_version = true

  settings = <<SETTINGS
  {
    "AntimalwareEnabled": true,
    "RealtimeProtectionEnabled": true,
    "ScheduledScanSettings": {
        "isEnabled": true,
        "scanType": "Quick",
        "day": 0,
        "time": 120
    },
    "Exclusions": {
        "Extensions": ".log;.txt",
        "Paths": "C:\\\\Program Files\\\\App",
        "Processes": "app1.exe;app2.exe"
    }
  }
  SETTINGS
}

