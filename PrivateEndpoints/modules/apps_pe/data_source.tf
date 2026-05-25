data "azurerm_resource_group" "rg" {
  name = var.rg_name
}

data "azurerm_resources" "apps" {
  resource_group_name = var.rg_name
  type                = "Microsoft.Web/sites"
}

data "azurerm_subnet" "web" {
  name                 = "Web"
  virtual_network_name = var.vnet_name
  resource_group_name  = var.rg_name
}

data "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = var.rg_name
}

data "azurerm_network_interface" "app_nic" {
  for_each            = toset([for app in data.azurerm_resources.apps.resources : app.name])
  name                = "${each.value}-nic"
  resource_group_name = var.rg_name
  depends_on          = [azurerm_private_endpoint.app_pe]
}

data "azurerm_linux_web_app" "app" {
  for_each            = toset([for app in data.azurerm_resources.apps.resources : app.name])
  name                = each.value
  resource_group_name = var.rg_name
}