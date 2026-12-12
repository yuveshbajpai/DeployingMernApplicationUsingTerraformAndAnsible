output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "web_vm_public_ip" {
  description = "Public IP address of the web VM"
  value       = azurerm_public_ip.web.ip_address
}

output "web_vm_private_ip" {
  description = "Private IP address of the web VM"
  value       = azurerm_network_interface.web.private_ip_address
}

output "database_vm_private_ip" {
  description = "Private IP address of the database VM"
  value       = azurerm_network_interface.database.private_ip_address
}