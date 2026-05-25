output "db" {
  value = toset([for db in data.azurerm_resources.db.resources : db.name])
}
output "db_hostname" {
  value = data.azurerm_mssql_server.db
}
output "db_private_ip" {
  value = data.azurerm_network_interface.db_nic
}