output "load_balancer_name" {
  value       = azurerm_lb.linux_lb.name
  description = "Name of the public-facing Load Balancer"
}

output "load_balancer_public_ip" {
  value       = azurerm_public_ip.lb_public_ip.ip_address
  description = "Public IP address of the Load Balancer"
}

output "load_balancer_fqdn" {
  value       = azurerm_public_ip.lb_public_ip.fqdn
  description = "FQDN of the Load Balancer"
}

