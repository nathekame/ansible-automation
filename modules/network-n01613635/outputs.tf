output "vnet_name" {
  value       = azurerm_virtual_network.n01613635-vnet.name
}

output "subnet_name" {
  value       = azurerm_subnet.n01613635-subnet.name
}

output "subnet_id" {
  value = azurerm_subnet.n01613635-subnet.id
}
