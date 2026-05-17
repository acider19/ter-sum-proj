variable "project_name" {
  type        = string
  description = "Name of the project"
}

variable "env_name" {
  type        = string
  description = "Name of the environment"
}

###cloud vars

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

# vpc vars
variable "vpc_name" {
  type        = string
  description = ""
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

# sg vars
variable "sg_name" {
  type        = string
  description = "sg name"
}

# ubuntu image var
variable "image" {
  type        = string
  description = "os image for vms"
}

# vms vars
variable "vm_name" {
  type        = string
  description = "vm name"
}
variable "vms_ssh_root_key" {
  type        = string
  description = "ssh-keygen -t ed25519"
}
variable "vms_username" {
  type        = string
  description = "vms username"
}
variable "vms_packages" {
  type        = list(string)
  description = "packages for install on vms"
  default     = ["nginx", "jq", "curl"]
}

variable "vms_runcmd" {
  type        = list(list(string))
  description = "runcmd for vms"
  default     = []
}

# registry vars
variable "registry_name" {
  type        = string
  description = "registry name"
}

# mdb vars
variable "mdb_name" {
  type        = string
  description = "mdb name"
}

# database vars
variable "database_mdb_name" {
  type        = string
  description = "database name"
}
variable "database_mdb_user" {
  type        = string
  description = "database user"
}
# variable "database_mdb_password" {
#   type        = string
#   description = "database password"
#   sensitive   = true
# }
