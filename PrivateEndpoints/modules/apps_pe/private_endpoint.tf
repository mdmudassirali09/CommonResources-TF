resource "azurerm_private_endpoint" "app_pe" {
  for_each                      = { for app in data.azurerm_resources.apps.resources : app.name => app }
  name                          = "${each.value.name}-pe"
  location                      = data.azurerm_resource_group.rg.location
  resource_group_name           = var.rg_name
  subnet_id                     = data.azurerm_subnet.web.id
  custom_network_interface_name = "${each.value.name}-nic"
  private_service_connection {
    name                           = "${each.value.name}-pe"
    private_connection_resource_id = each.value.id
    subresource_names              = ["sites"]
    is_manual_connection           = false
  }
  private_dns_zone_group {
    name                 = "privatelink.azurewebsites.net"
    private_dns_zone_ids = [azurerm_private_dns_zone.app_dns_zone.id]
  }
  lifecycle {
    ignore_changes = all
  }
  tags = var.tags
}