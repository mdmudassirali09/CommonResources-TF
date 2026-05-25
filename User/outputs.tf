# User Creation
output "user_name" {
  value = var.user_name
}
output "user_email" {
  value = var.user_email
}
output "user_password" {
  value     = random_password.user_password[0].result
  sensitive = true
}
