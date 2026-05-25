output "blob" {
  value = toset([for blob in data.azurerm_resources.blob.resources : blob.name])
}
output "blob_private_ip" {
  value = data.azurerm_network_interface.blob_nic
}