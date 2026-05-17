# создание секрета в Lockbox
resource "yandex_lockbox_secret" "my_secret" {
  description = "password for MySQL database"
  name        = "mysql_db_password"
  password_payload_specification {
    password_key = "db_password"
    length       = var.length
  }
}

# создание версии секрета
resource "yandex_lockbox_secret_version" "my_secret_version" {
  secret_id = yandex_lockbox_secret.my_secret.id
}
