provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "task-rg"
  location = "westeurope"
}

resource "azurerm_app_service_plan" "plan" {
  name                = "task-plan"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku {
    tier = "Basic"
    size = "B1"
  }
}

resource "azurerm_app_service" "uat" {
  name                = "task-api-uat"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  app_service_plan_id = azurerm_app_service_plan.plan.id
}

resource "azurerm_app_service" "preprod" {
  name                = "task-api-preprod"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  app_service_plan_id = azurerm_app_service_plan.plan.id
}

resource "azurerm_app_service" "prod" {
  name                = "task-api-prod"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  app_service_plan_id = azurerm_app_service_plan.plan.id
}
