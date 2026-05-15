resource "yandex_container_registry" "default" {
  name = var.registry_name

  labels = {
    my-label = "my-label-value"
  }
}
