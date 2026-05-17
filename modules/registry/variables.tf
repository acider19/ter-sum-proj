variable "registry_name" {
  type        = string
  description = "Name of the registry"
}
variable "my_labels" {
  type        = map(string)
  description = "Labels for the registry"
}
