variable "subscription_id" {}
variable "tenant_id" {}

variable "rg_name" {}
variable "location" {}
variable "vnet_name" {
  default = ""
}
variable "root_vnet_name" {
  default = ""
}
variable "address_prefix" {
  default = ""
}
variable "redirect_uris" {
  type    = list(string)
  default = []
}

variable "pat" {
  default = ""
}
variable "org" {
  default = ""
}
variable "project" {
  default = ""
}

variable "tags" {}

variable "selector" {
  type = map(string)
}