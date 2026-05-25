# Create Virtual Network
resource "azurerm_virtual_network" "vnet" {
  count               = var.selector.vnet == "Yes" ? 1 : 0
  name                = var.vnet_name != "" ? var.vnet_name : "${var.rg_name}-vnet"
  resource_group_name = var.rg_name
  location            = var.location
  address_space       = ["${var.address_prefix}/16"]
  tags                = var.tags
}
# Create Subnet Web
resource "azurerm_subnet" "web" {
  count                = var.selector.vnet == "Yes" ? 1 : 0
  name                 = "Web"
  resource_group_name  = azurerm_virtual_network.vnet[0].resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet[0].name
  address_prefixes     = ["${join(".", slice(split(".", var.address_prefix), 0, 2))}.0.0/24"]
}
# Create Subnet DB
resource "azurerm_subnet" "db" {
  count                = var.selector.vnet == "Yes" ? 1 : 0
  name                 = "DB"
  resource_group_name  = azurerm_virtual_network.vnet[0].resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet[0].name
  address_prefixes     = ["${join(".", slice(split(".", var.address_prefix), 0, 2))}.1.0/24"]
  service_endpoints = [
    "Microsoft.sql"
  ]
}
# Create Subnet Integration
resource "azurerm_subnet" "integration" {
  count                = var.selector.vnet == "Yes" ? 1 : 0
  name                 = "Integration"
  resource_group_name  = azurerm_virtual_network.vnet[0].resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet[0].name
  address_prefixes     = ["${join(".", slice(split(".", var.address_prefix), 0, 2))}.2.0/24"]
  service_endpoints = [
    "Microsoft.sql",
    "Microsoft.Storage"
  ]
  delegation {
    name = "Microsoft.Web/serverFarms"
    service_delegation {
      name = "Microsoft.Web/serverFarms"
    }
  }
  lifecycle {
    ignore_changes = all
  }
}
# Get Root VNet Data
data "azurerm_resources" "root_vnet" {
  count = var.selector.vnet == "Yes" ? 1 : 0
  name  = var.root_vnet_name
  type  = "Microsoft.Network/virtualNetworks"
}
# Create Peering VNet-Root
resource "azurerm_virtual_network_peering" "vnet-root" {
  count                     = var.selector.vnet == "Yes" ? 1 : 0
  name                      = "${azurerm_virtual_network.vnet[0].name}-to-${var.root_vnet_name}"
  resource_group_name       = azurerm_virtual_network.vnet[0].resource_group_name
  virtual_network_name      = azurerm_virtual_network.vnet[0].name
  remote_virtual_network_id = data.azurerm_resources.root_vnet[0].resources[0].id
  allow_forwarded_traffic   = true
}
# Create Peering Root-Vnet
resource "azurerm_virtual_network_peering" "root-vnet" {
  count                     = var.selector.vnet == "Yes" ? 1 : 0
  name                      = "${var.root_vnet_name}-to-${azurerm_virtual_network.vnet[0].name}"
  resource_group_name       = data.azurerm_resources.root_vnet[0].resources[0].resource_group_name
  virtual_network_name      = var.root_vnet_name
  remote_virtual_network_id = azurerm_virtual_network.vnet[0].id
  allow_forwarded_traffic   = true
}