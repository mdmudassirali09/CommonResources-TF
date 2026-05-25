data "twingate_remote_network" "remote_network" {
  name = var.remote_network_name
}

resource "twingate_resource" "app" {
  for_each          = toset([for app in data.azurerm_resources.apps.resources : app.name])
  name              = data.azurerm_linux_web_app.app[each.value].name
  address           = data.azurerm_network_interface.app_nic[each.value].private_ip_address
  alias             = data.azurerm_linux_web_app.app[each.value].default_hostname
  remote_network_id = data.twingate_remote_network.remote_network.id
  access_group {
    group_id = var.group_id
  }
  protocols = {
    allow_icmp = true
    tcp = {
      policy = "RESTRICTED"
      ports  = ["80", "8080", "443"]
    }
    udp = {
      policy = "ALLOW_ALL"
    }
  }
}