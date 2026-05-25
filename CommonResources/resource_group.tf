# Create Resource Group
resource "azurerm_resource_group" "rg" {
  count    = var.selector.rg == "Yes" ? 1 : 0
  name     = var.rg_name
  location = var.location
  tags     = var.tags
}
# Existing Resource Group
data "azurerm_resource_group" "rg" {
  count = (!(var.selector.rg == "Yes") && (var.selector.groups == "Yes" || var.selector.apps == "Yes")) ? 1 : 0
  name  = var.rg_name
}