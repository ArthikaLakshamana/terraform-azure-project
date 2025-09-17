resource "azurerm_linux_virtual_machine" "vm" {
  name                  = "vm-sep17"
  location              = azurerm_resource_group.rg.location
  resource_group_name   = azurerm_resource_group.rg.name
  size                  = "Standard_B1s"
  admin_username        = "Arthika"
  admin_password        = "gmansh@141025" 
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic.id
  ]
  custom_data = filebase64("${path.module}/cloud-init.sh")

  os_disk {
    name                 = "vm-sep17-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }
}

