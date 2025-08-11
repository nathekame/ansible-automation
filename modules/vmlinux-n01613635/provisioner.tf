resource "null_resource" "display_linux_hostname" {
  for_each = azurerm_linux_virtual_machine.linux_vm

  provisioner "remote-exec" {
    inline = [
      "echo 'Connected to:' $(hostname)"
    ]

    connection {
      type     = "ssh"
      user     = var.admin_username
      password = var.admin_password
      host     = azurerm_public_ip.linux_pip[each.key].ip_address
      port     = 22
      timeout  = "2m"
    }
  }

  depends_on = [azurerm_linux_virtual_machine.linux_vm]
}

