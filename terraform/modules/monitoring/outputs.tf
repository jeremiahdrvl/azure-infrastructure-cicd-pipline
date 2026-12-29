output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics Workspace"
  value       = azurerm_log_analytics_workspace.main.id
}

output "action_group_id" {
  description = "Resource ID of the Azure Monitor Action Group"
  value       = azurerm_monitor_action_group.main.id
}

output "activity_log_alert_id" {
  description = "Resource ID of the Activity Log Alert"
  value       = azurerm_monitor_activity_log_alert.vnet_changes.id
}