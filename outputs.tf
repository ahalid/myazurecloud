# ============================================================
# Outputs - Display important information after deployment
# ============================================================

output "resource_group_name" {
  description = "The name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "vm_name" {
  description = "The name of the Windows Virtual Machine"
  value       = azurerm_windows_virtual_machine.main.name
}

output "vm_id" {
  description = "The ID of the Windows Virtual Machine"
  value       = azurerm_windows_virtual_machine.main.id
}

output "public_ip_address" {
  description = "The public IP address assigned to the VM"
  value       = azurerm_public_ip.main.ip_address
}

output "private_ip_address" {
  description = "The private IP address assigned to the VM"
  value       = azurerm_network_interface.main.private_ip_address
}

output "admin_username" {
  description = "The admin username for the VM"
  value       = var.admin_username
}

output "rdp_connection_string" {
  description = "RDP connection command for Windows"
  value       = "mstsc /v:${azurerm_public_ip.main.ip_address}"
}
