data "twingate_remote_network" "remote_network" {
  name = var.remote_network_name
}

resource "twingate_resource" "blob" {
  for_each          = toset([for blob in data.azurerm_resources.blob.resources : blob.name])
  name              = each.value
  address           = data.azurerm_network_interface.blob_nic[each.value].private_ip_address
  alias             = "${each.value}.blob.core.windows.net"
  remote_network_id = data.twingate_remote_network.remote_network.id
  access_group {
    group_id = var.group_id
  }
  protocols = {
    allow_icmp = true
    tcp_config = {
      policy = "ALLOW_ALL"
      ports  = null
    }
    udp = {
      policy = "ALLOW_ALL"
    }
  }
}