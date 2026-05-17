resource "yandex_mdb_mysql_database" "my_db" {
  cluster_id = var.cluster_id
  name       = var.db_name
}

resource "yandex_mdb_mysql_user" "my_user" {
  depends_on = [yandex_mdb_mysql_database.my_db]
  cluster_id = var.cluster_id
  name       = var.db_user
  password   = var.db_password

  permission {
    database_name = var.db_name
    roles         = ["ALL"]
  }

  connection_limits {
    max_questions_per_hour   = 0
    max_updates_per_hour     = 0
    max_connections_per_hour = 0
    max_user_connections     = 0
  }

  global_permissions = ["PROCESS"]

  authentication_plugin = "SHA256_PASSWORD"
}
