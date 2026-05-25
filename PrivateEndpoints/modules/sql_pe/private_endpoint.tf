resource "azurerm_private_endpoint" "db_pe" {
  for_each                      = { for db in data.azurerm_resources.db.resources : db.name => db }
  name                          = "${each.value.name}-server-pe"
  location                      = data.azurerm_resource_group.rg.location
  resource_group_name           = var.rg_name
  subnet_id                     = data.azurerm_subnet.db.id
  custom_network_interface_name = "${each.value.name}-server-nic"
  private_service_connection {
    name                           = "${each.value.name}-pe"
    private_connection_resource_id = each.value.id
    subresource_names              = ["sqlServer"]
    is_manual_connection           = false
  }
  private_dns_zone_group {
    name                 = "privatelink.database.windows.net"
    private_dns_zone_ids = [azurerm_private_dns_zone.db_dns_zone.id]
  }
  lifecycle {
    ignore_changes = all
  }
  tags = var.tags
}