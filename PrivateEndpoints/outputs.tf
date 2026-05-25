output "Twingate-App-Data" {
  value = var.selector.apps == "Yes" ? {
    for app in module.apps_pe[0].app : app => {
      name : app
      hostname : module.apps_pe[0].app_hostname[app].default_hostname
      private_ip : module.apps_pe[0].app_private_ip[app].private_ip_address
    }
  } : {}
}
output "Twingate-blob-Data" {
  value = var.selector.blob == "Yes" ? {
    for blob in module.blob_pe[0].blob : blob => {
      name : blob
      hostname : "${blob}.blob.core.windows.net"
      private_ip : module.blob_pe[0].blob_private_ip[blob].private_ip_address
    }
  } : {}
}
output "Twingate-db-Data" {
  value = var.selector.sql == "Yes" ?  {
    for db in module.sql_pe[0].db : db => {
      name : db
      hostname : module.sql_pe[0].db_hostname[db].fully_qualified_domain_name
      private_ip : module.sql_pe[0].db_private_ip[db].private_ip_address
    }
  } : {}
}