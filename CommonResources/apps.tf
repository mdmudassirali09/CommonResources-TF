# Create Auth App
resource "azuread_application" "auth" {
  count        = var.selector.apps == "Yes" ? 1 : 0
  display_name = "${var.rg_name}-auth-app"
  web {
    redirect_uris = var.redirect_uris
  }
  password {
    display_name = var.rg_name
  }
}
resource "azuread_service_principal" "auth" {
  count     = var.selector.apps == "Yes" ? 1 : 0
  client_id = azuread_application.auth[0].client_id
  feature_tags {
    enterprise = true
  }
}
# Create Deployment App
resource "azuread_application" "deployment" {
  count        = var.selector.apps == "Yes" ? 1 : 0
  display_name = "${var.rg_name}-deployment-app"
}
resource "azuread_service_principal" "deployment" {
  count     = var.selector.apps == "Yes" ? 1 : 0
  client_id = azuread_application.deployment[0].client_id
  feature_tags {
    enterprise = true
  }
}
# Assign KeyVault Permissions to Auth App
resource "azuread_group_member" "keyvault" {
  count            = var.selector.apps == "Yes" && var.selector.groups == "Yes" ? 1 : 0
  group_object_id  = azuread_group.keyvault[0].object_id
  member_object_id = azuread_service_principal.auth[0].object_id
}
# Assign RG Permissions to Deployment App
resource "azuread_group_member" "deployment" {
  count            = var.selector.apps == "Yes" && var.selector.groups == "Yes" ? 1 : 0
  group_object_id  = azuread_group.rg_contributor[0].object_id
  member_object_id = azuread_service_principal.deployment[0].object_id
}
resource "azurerm_role_assignment" "deployment" {
  count                = var.selector.apps == "Yes" && var.selector.groups != "Yes" ? 1 : 0
  scope                = try(azurerm_resource_group.rg[0].id, data.azurerm_resource_group.rg[0].id)
  role_definition_name = "Contributor"
  principal_id         = azuread_application.deployment[0].object_id
}