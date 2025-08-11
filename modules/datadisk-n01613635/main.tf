locals {
   tags = {
    assignment      = var.assignment
    name            = var.name
    expirationDate  = var.expirationDate
    environment     = var.environment
  }
}


resource "azurerm_managed_disk" "n01613635-data-disk" {
  for_each = { for idx, vm_id in var.vm_ids : idx => vm_id }

  name                 = "datadisk-${each.key + 1}"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = var.disk_sku
  create_option        = "Empty"
  disk_size_gb         = var.disk_size_gb
  tags = local.tags
}

resource "azurerm_virtual_machine_data_disk_attachment" "n01613635-attach-disk" {
  for_each = { for idx, vm_id in var.vm_ids : idx => vm_id }

  managed_disk_id     = azurerm_managed_disk.n01613635-data-disk[each.key].id
  virtual_machine_id  = each.value
  lun                 = each.key
  caching             = "ReadWrite"
  create_option       = "Attach"
}

