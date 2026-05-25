# Common Resources
output "rg_name" {
  value = var.rg_name
}
output "vnet_name" {
  value = var.vnet_name != "" ? var.vnet_name : "${var.rg_name}-vnet"
}
output "auth_client_id" {
  value = try(azuread_application.auth[0].client_id, "N/A")
}
output "auth_client_secret" {
  value     = try(azuread_application.auth[0].password, null)
  sensitive = true
}
