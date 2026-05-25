resource "azurerm_private_dns_zone" "db_dns_zone" {
  name                = "privatelink.database.windows.net"
  resource_group_name = var.rg_name
}
resource "azurerm_private_dns_zone_virtual_network_link" "db_link" {
  name                  = "db-dns-link"
  resource_group_name   = var.rg_name
  private_dns_zone_name = azurerm_private_dns_zone.db_dns_zone.name
  virtual_network_id    = data.azurerm_virtual_network.vnet.id
}