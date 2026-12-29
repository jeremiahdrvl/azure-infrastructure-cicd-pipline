resource "azurerm_log_analytics_workspace" "main" {
  name                = "law-cicd-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
  tags = {
    environment = var.environment
    managed_by  = "terraform"
    project     = "azure-infrastructure-cicd"
  }
}

resource "azurerm_monitor_action_group" "main" {
  name                = "action-group-cicd-${var.environment}"
  resource_group_name = var.resource_group_name
  short_name          = "cicd${var.environment}"

  email_receiver {
    name                    = "admin-email"
    email_address           = var.alert_email
    use_common_alert_schema = true
  }

  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "azurerm_monitor_activity_log_alert" "vnet_changes" {
  name                = "alert-vnet-changes-${var.environment}"
  location            = "global"
  resource_group_name = var.resource_group_name
  scopes              = [var.resource_group_id]
  description         = "Detects Azure Virtual Network write operations."
  enabled             = true

  criteria {
    category       = "Administrative"
    operation_name = "Microsoft.Network/virtualNetworks/write"
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }

  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}