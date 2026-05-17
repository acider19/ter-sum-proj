resource "yandex_container_registry" "default" {
  name = var.registry_name

  labels = var.my_labels
}
