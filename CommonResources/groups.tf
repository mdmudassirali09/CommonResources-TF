# Create RG Contributor Group
resource "azuread_group" "rg_contributor" {
  count            = var.selector.groups == "Yes" ? 1 : 0
  display_name     = "${var.rg_name}-rg-contributor"
  security_enabled = true
}
# Create Key Vault Contributor Group
resource "azuread_group" "keyvault" {
  count            = var.selector.groups == "Yes" ? 1 : 0
  display_name     = "${var.rg_name}-keyvault"
  security_enabled = true
}
# Create Admin DB Owner Group
resource "azuread_group" "admin_db_owner" {
  count            = var.selector.groups == "Yes" ? 1 : 0
  display_name     = "${var.rg_name}-admin-db-owner"
  security_enabled = true
}
#Create Admin DB Reader Group
resource "azuread_group" "admin_db_reader" {
  count            = var.selector.groups == "Yes" ? 1 : 0
  display_name     = "${var.rg_name}-admin-db-reader"
  security_enabled = true
}
# Create DB Owner Group
resource "azuread_group" "db_owner" {
  count            = var.selector.groups == "Yes" ? 1 : 0
  display_name     = "${var.rg_name}-db-owner"
  security_enabled = true
}
#Create DB Reader Group
resource "azuread_group" "db_reader" {
  count            = var.selector.groups == "Yes" ? 1 : 0
  display_name     = "${var.rg_name}-db-reader"
  security_enabled = true
}
# Assign RG Permissions to RG Contributor Group
resource "azurerm_role_assignment" "rg_contributor" {
  count                = var.selector.groups == "Yes" ? 1 : 0
  scope                = try(azurerm_resource_group.rg[0].id, data.azurerm_resource_group.rg[0].id)
  role_definition_name = "Contributor"
  principal_id         = azuread_group.rg_contributor[0].object_id
}