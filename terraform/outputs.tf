output "vm_public_ip" {
  value = yandex_compute_instance.web_vm.network_interface[0].nat_ip_address
}

output "registry_id" {
  value = yandex_container_registry.main.id
}

output "mysql_host_fqdn" {
  value = yandex_mdb_mysql_cluster.app_db.host[0].fqdn
}
