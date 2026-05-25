variable "subscription_id" {}

variable "rg_name" {}
variable "vnet_name" {}
variable "twingate_api_token" {}
variable "twingate_network" {}
variable "twingate_remote_network" {}
variable "twingate_group_id" {}

variable "selector" {
  type = map(string)
}

variable "tags" {}