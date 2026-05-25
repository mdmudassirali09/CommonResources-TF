# Create Private Endpoints
module "apps_pe" {
  count               = var.selector.apps == "Yes" ? 1 : 0
  source              = "./modules/apps_pe"
  rg_name             = var.rg_name
  vnet_name           = var.vnet_name
  remote_network_name = var.twingate_remote_network
  group_id            = var.twingate_group_id
  tags                = var.tags
}

module "blob_pe" {
  count               = var.selector.blob == "Yes" ? 1 : 0
  source              = "./modules/blob_pe"
  rg_name             = var.rg_name
  vnet_name           = var.vnet_name
  remote_network_name = var.twingate_remote_network
  group_id            = var.twingate_group_id
  tags                = var.tags
}

module "sql_pe" {
  count               = var.selector.sql == "Yes" ? 1 : 0
  source              = "./modules/sql_pe"
  rg_name             = var.rg_name
  vnet_name           = var.vnet_name
  remote_network_name = var.twingate_remote_network
  group_id            = var.twingate_group_id
  tags                = var.tags
}