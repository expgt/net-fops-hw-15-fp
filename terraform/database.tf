data "yandex_lockbox_secret" "db_secret" {
  name = "mysql-app-secret"
}

data "yandex_lockbox_secret_version" "db_secret_version" {
  secret_id = data.yandex_lockbox_secret.db_secret.id
}

locals {
  db_password = [
    for entry in data.yandex_lockbox_secret_version.db_secret_version.entries :
    entry.text_value if entry.key == "db_password"
  ][0]
}

resource "yandex_mdb_mysql_cluster" "app_db" {
  name               = "app-mysql-cluster"
  environment        = var.db_config.environment
  network_id         = yandex_vpc_network.vpc.id
  version            = var.db_config.version
  security_group_ids = [yandex_vpc_security_group.db_sg.id]

  resources {
    resource_preset_id = var.db_config.preset_id
    disk_type_id       = var.db_config.disk_type
    disk_size          = var.db_config.disk_size
  }

  host {
    zone      = var.zone
    subnet_id = yandex_vpc_subnet.subnet.id
  }
}

resource "yandex_mdb_mysql_database" "app_database" {
  cluster_id = yandex_mdb_mysql_cluster.app_db.id
  name       = var.db_config.db_name
}

resource "yandex_mdb_mysql_user" "app_user" {
  cluster_id = yandex_mdb_mysql_cluster.app_db.id
  name       = var.db_config.db_user
  password   = local.db_password

  permission {
    database_name = yandex_mdb_mysql_database.app_database.name
    roles         = ["ALL"]
  }
}
