resource "azurerm_resource_group" "main" {
  name     = "rg-cicd-${var.environment}"
  location = var.location

  tags = {
    environment = "dev"
    managed_by  = "terraform"
    project     = "azure-infrastructure-cicd"
  }
}

module "networking" {
  source = "../../modules/networking"

  environment         = var.environment
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  vnet_cidr   = "10.10.0.0/16"
  subnet_cidr = "10.10.1.0/24"
}

module "monitoring" {
  source = "../../modules/monitoring"

  environment         = var.environment
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  resource_group_id   = azurerm_resource_group.main.id

  alert_email = var.alert_email
}