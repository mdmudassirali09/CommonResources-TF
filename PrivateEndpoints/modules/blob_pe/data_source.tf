data "azurerm_resource_group" "rg" {
  name = var.rg_name
}

data "azurerm_resources" "blob" {
  resource_group_name = var.rg_name
  type                = "Microsoft.Storage/storageAccounts"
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

data "azurerm_network_interface" "blob_nic" {
  for_each            = toset([for blob in data.azurerm_resources.blob.resources : blob.name])
  name                = "${each.value}-blob-nic"
  resource_group_name = var.rg_name
  depends_on          = [azurerm_private_endpoint.blob_pe]
}