output "vm_public_ip" {
  value = azurerm_public_ip.dc.ip_address
}


output "sentinel_workspace_id" {
  value = azurerm_log_analytics_workspace.lab.workspace_id
}