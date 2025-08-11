output "linux_vm_hostnames" {
  value = {
    for k, vm in azurerm_linux_virtual_machine.linux_vm : k => vm.computer_name
  }
  description = "Hostnames of all Linux VMs"
}

output "linux_vm_fqdns" {
  value = {
    for k, pip in azurerm_public_ip.linux_pip : k => pip.fqdn
  }
  description = "FQDNs of all Linux VMs"
}

output "linux_vm_private_ips" {
  value = {
    for k, nic in azurerm_network_interface.linux_nic : k => nic.ip_configuration[0].private_ip_address
  }
  description = "Private IP addresses of all Linux VMs"
}

output "linux_vm_public_ips" {
  value = {
    for k, pip in azurerm_public_ip.linux_pip : k => pip.ip_address
  }
  description = "Public IP addresses of all Linux VMs"
}

output "linux_vm_nics" {
  value = {
    for k, nic in azurerm_network_interface.linux_nic :
    k => nic.id
  }
}


output "linux_vm_ids" {
  description = "List of VM resource IDs"
  value       = [for vm in azurerm_linux_virtual_machine.linux_vm : vm.id]
}

