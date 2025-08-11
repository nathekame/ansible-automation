output "vnet_name" {
  value = module.network.vnet_name
}

output "subnet_name" {
  value = module.network.subnet_name
}


output "common_log_workspace" {
  value = module.common_services.log_analytics_workspace_name
}

output "common_recovery_vault" {
  value = module.common_services.recovery_services_vault_name
}

output "common_storage_account" {
  value = module.common_services.storage_account_name
}


output "linux_hostnames" {
  value = module.linux_vms.linux_vm_hostnames
}

output "linux_fqdns" {
  value = module.linux_vms.linux_vm_fqdns
}

output "linux_private_ips" {
  value = module.linux_vms.linux_vm_private_ips
}

output "linux_public_ips" {
  value = module.linux_vms.linux_vm_public_ips
}  


output "windows_hostnames" {
  value = module.windows_vms.windows_vm_hostnames
}

output "windows_fqdns" {
  value = module.windows_vms.windows_vm_fqdns
}

output "windows_private_ips" {
  value = module.windows_vms.windows_vm_private_ips
}

output "windows_public_ips" {
  value = module.windows_vms.windows_vm_public_ips
}


output "lb_name" {
  value = module.loadbalancer.load_balancer_name
}

output "lb_ip" {
  value = module.loadbalancer.load_balancer_public_ip
}

output "lb_fqdn" {
  value = module.loadbalancer.load_balancer_fqdn
}


output "db_name" {
  value = module.database.postgresql_server_name
}

output "db_fqdn" {
  value = module.database.postgresql_fqdn
} 
