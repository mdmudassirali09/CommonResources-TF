data "azurerm_resource_group" "rg" {
  name = var.rg_name
}

data "azurerm_resources" "db" {
  resource_group_name = var.rg_name
  type                = "Microsoft.sql/servers"
}

data "azurerm_subnet" "db" {
  name                 = "DB"
  virtual_network_name = var.vnet_name
  resource_group_name  = var.rg_name
}

data "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = var.rg_name
}

data "azurerm_network_interface" "db_nic" {
  for_each            = toset([for db in data.azurerm_resources.db.resources : db.name])
  name                = "${each.value}-server-nic"
  resource_group_name = var.rg_name
  depends_on          = [azurerm_private_endpoint.db_pe]
}

data "azurerm_mssql_server" "db" {
  for_each            = toset([for db in data.azurerm_resources.db.resources : db.name])
  name                = each.value
  resource_group_name = var.rg_name
}