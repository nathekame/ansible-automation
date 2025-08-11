output "data_disk_ids" {
  value       = [for disk in azurerm_managed_disk.n01613635-data-disk : disk.id]
    
  description = "IDs of the data disks created"
}

output "data_disk_names" {
  value       = [for disk in azurerm_managed_disk.n01613635-data-disk : disk.name]
  description = "Names of the data disks created"
}

