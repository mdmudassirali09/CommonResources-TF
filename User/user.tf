# Generate Random Password
resource "random_password" "user_password" {
  count  = var.type == "New" ? 1 : 0
  length = 16
}
# Create new user
resource "azuread_user" "user" {
  count               = var.type == "New" ? 1 : 0
  user_principal_name = var.user_email
  display_name        = var.user_name
  password            = random_password.user_password[0].result
}
# Invite Existing User
resource "azuread_invitation" "name" {
  count              = var.type == "Guest" ? 1 : 0
  user_display_name  = var.user_name
  user_email_address = var.user_email
  redirect_url       = "https://portal.azure.com"
}