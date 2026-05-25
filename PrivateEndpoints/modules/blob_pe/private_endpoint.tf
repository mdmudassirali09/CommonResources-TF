resource "azurerm_private_endpoint" "blob_pe" {
  for_each                      = { for blob in data.azurerm_resources.blob.resources : blob.name => blob }
  name                          = "${each.value.name}-blob-pe"
  location                      = data.azurerm_resource_group.rg.location
  resource_group_name           = var.rg_name
  subnet_id                     = data.azurerm_subnet.web.id
  custom_network_interface_name = "${each.value.name}-blob-nic"
  private_service_connection {
    name                           = "${each.value.name}-pe"
    private_connection_resource_id = each.value.id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }
  private_dns_zone_group {
    name                 = "privatelink.blob.core.windows.net"
    private_dns_zone_ids = [azurerm_private_dns_zone.blob_dns_zone.id]
  }
  lifecycle {
    ignore_changes = all
  }
  tags = var.tags
}