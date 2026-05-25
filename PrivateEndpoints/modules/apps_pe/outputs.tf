output "app" {
  value = toset([for app in data.azurerm_resources.apps.resources : app.name])
}
output "app_hostname" {
  value = data.azurerm_linux_web_app.app
}
output "app_private_ip" {
  value = data.azurerm_network_interface.app_nic
}