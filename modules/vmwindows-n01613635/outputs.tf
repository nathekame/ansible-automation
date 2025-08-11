
output "windows_vm_ids" {
  description = "ID of the Windows VM"
  value       = [for vm in azurerm_windows_virtual_machine.windows_vm : vm.id]
}

output "windows_vm_hostnames" {
  value = {
    for idx in range(var.vm_count) : idx => azurerm_windows_virtual_machine.windows_vm[idx].computer_name
  }
  description = "Hostnames of the Windows VMs"
}

output "windows_vm_fqdns" {
  value = {
    for idx in range(var.vm_count) : idx => azurerm_public_ip.windows_pip[idx].fqdn
  }
  description = "FQDNs of the Windows VMs"
}

output "windows_vm_private_ips" {
  value = {
    for idx in range(var.vm_count) : idx => azurerm_network_interface.windows_nic[idx].ip_configuration[0].private_ip_address
  }
  description = "Private IPs of the Windows VMs"
}

output "windows_vm_public_ips" {
  value = {
    for idx in range(var.vm_count) : idx => azurerm_public_ip.windows_pip[idx].ip_address
  }
  description = "Public IPs of the Windows VMs"
}

