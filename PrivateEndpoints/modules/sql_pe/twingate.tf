data "twingate_remote_network" "remote_network" {
  name = var.remote_network_name
}

resource "twingate_resource" "db" {
  for_each          = toset([for db in data.azurerm_resources.db.resources : db.name])
  name              = data.azurerm_mssql_server.db[each.value].name
  address           = data.azurerm_network_interface.db_nic[each.value].private_ip_address
  alias             = data.azurerm_mssql_server.db[each.value].fully_qualified_domain_name
  remote_network_id = data.twingate_remote_network.remote_network.id
  access_group {
    group_id = var.group_id
  }
  protocols = {
    allow_icmp = true
    tcp_config = {
      policy = "RESTRICTED"
      ports  = ["1433"]
    }
    udp = {
      policy = "ALLOW_ALL"
    }
  }
}