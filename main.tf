module "resource_group" {
  source          = "./modules/resource-group-n01613635"
  resource_group_name            = "n01613635-rg"
  location        = "East US"

  assignment           =  "CCGC 5502 Automation Assignment"
  name                 =  "norbert.athekame"
  expirationDate       =  "2025-12-31"
  environment          =  "Learning"
}


module "network" {
  source              = "./modules/network-n01613635"
  vnet_name           = "n01613635-vnet"
  vnet_address_space  = ["10.0.0.0/16"]
  subnet_name         = "n01613635-subnet"
  subnet_prefix       = "10.0.1.0/24"
  nsg_name            = "n01613635-nsg"
  location            = "East US"
  resource_group_name = "n01613635-rg"

  assignment           =  "CCGC 5502 Automation Assignment"
  name                 =  "norbert.athekame"
  expirationDate       =  "2025-12-31"
  environment          =  "Learning"
}


module "common_services" {
  source                = "./modules/common-n01613635"

  resource_group_name   = "n01613635-rg"
  location              = "East US"

  log_analytics_name    = "n01613635-log-analytics"
  log_retention_days    = 30

  recovery_vault_name   = "n01613635-vault"

  storage_account_name  = "n01613635commonstore"

  assignment           =  "CCGC 5502 Automation Assignment"
  name                 =  "norbert.athekame"
  expirationDate       =  "2025-12-31"
  environment          =  "Learning"
}



module "linux_vms" {
  source                         = "./modules/vmlinux-n01613635"
  prefix                         = "n01613635"
  resource_group_name            = "n01613635-rg"
  location                       = "East US"
  subnet_id                      = module.network.subnet_id
  boot_diagnostics_storage_uri   = module.common_services.storage_account_blob_endpoint
  admin_username                 = "azureuser"
  admin_password                 = "P@ssw0rd1234"

  assignment                     =  "CCGC 5502 Automation Assignment"
  name                           =  "norbert.athekame"  
  expirationDate                 =  "2025-12-31"
  environment                    =  "Learning"
}


module "windows_vms" {
  source                         = "./modules/vmwindows-n01613635"
  prefix                         = "n01613635"
  resource_group_name            = "n01613635-rg"
  location                       = "East US"
  subnet_id                      = module.network.subnet_id
  boot_diagnostics_storage_uri   = module.common_services.storage_account_blob_endpoint
  admin_username                 = "azureadmin"
  admin_password                 = "SecureP@ssw0rd!"
  vm_count                       = 1

  assignment                     =  "CCGC 5502 Automation Assignment"
  name                           =  "norbert.athekame"
  expirationDate                 =  "2025-12-31"
  environment                    =  "Learning"
}



module "datadisks" {
  source              = "./modules/datadisk-n01613635"
  resource_group_name = "n01613635-rg"
  location            = "East US"
  vm_ids              = [
    module.linux_vms.linux_vm_ids[0],
    module.linux_vms.linux_vm_ids[1],
    module.linux_vms.linux_vm_ids[2],
    module.windows_vms.windows_vm_ids[0]
  ]

  assignment                     =  "CCGC 5502 Automation Assignment"
  name                           =  "norbert.athekame"
  expirationDate                 =  "2025-12-31"
  environment                    =  "Learning"
}


module "loadbalancer" {
  source              = "./modules/loadbalancer-n01613635"
  prefix              = "n01613635"
  location            = "East US"
  resource_group_name = "n01613635-rg"
 
  nic_ids = {
    vm1 = module.linux_vms.linux_vm_nics["vm1"]
    vm2 = module.linux_vms.linux_vm_nics["vm2"]
    vm3 = module.linux_vms.linux_vm_nics["vm3"]
  }
  

  assignment                     =  "CCGC 5502 Automation Assignment"
  name                           =  "norbert.athekame"
  expirationDate                 =  "2025-12-31"
  environment                    =  "Learning"
}


module "database" {
  source              = "./modules/database-n01613635"
  prefix              = "n01613635"
  location            = "East US"
  resource_group_name = "n01613635-rg"
  db_admin_username   = "dbadmin"
  db_admin_password   = "SecureP@ssword123!"
  
  assignment                    =  "CCGC 5502 Automation Assignment"
  name                          =  "norbert.athekame"
  expirationDate                =  "2025-12-31"
  environment                   =  "Learning"
}



resource "null_resource" "ansible_provision" {
  depends_on = [
    module.linux_vms
  ]

  provisioner "local-exec" {
    command = <<EOT
        ANSIBLE_CONFIG=${path.module}/ansible/ansible.cfg \
        ansible-playbook ${path.module}/ansible/n01613635-playbook.yml \
       -i ${path.module}/ansible/hosts -l linux
        EOT
  }
}

