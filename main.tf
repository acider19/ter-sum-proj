# префикс для именования ресурсов
locals {
  name_prefix = "${var.project_name}-${var.env_name}"
}

#  создание VPC
module "vpc" {
  source   = "./modules/vpc"
  vpc_name = "${local.name_prefix}-${var.vpc_name}"
  subnets = [
    {
      zone           = var.default_zone
      v4_cidr_blocks = var.default_cidr
    }
  ]
}

# создание группы безопасности
module "sg" {
  source     = "./modules/sg"
  network_id = module.vpc.vpc_id
  sg_name    = "${local.name_prefix}-${var.sg_name}"
}

# создание user_data для ВМ
locals {
  user_data = templatefile("${path.module}/cloud-init.yaml", {
    username       = var.vms_username
    ssh_public_key = file(var.vms_ssh_root_key)
    packages       = jsonencode(var.vms_packages)
    runcmd         = jsonencode(var.vms_runcmd)
  })
}

# создание ВМ
module "web_server" {
  source             = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main"
  env_name           = "${var.project_name}-${var.env_name}"
  network_id         = module.vpc.vpc_id
  subnet_zones       = [module.vpc.subnet_zone[0]]
  subnet_ids         = [module.vpc.subnet_id[0]]
  instance_name      = "${local.name_prefix}-${var.vm_name}"
  instance_count     = 1
  image_family       = var.image
  public_ip          = true
  security_group_ids = [module.sg.security_group_id]
  labels = {
    project = var.project_name
  }
  metadata = {
    user-data          = local.user_data
    serial-port-enable = 1
  }
}

# создание кластера MDB
module "cluster_mdb" {
  source    = "./modules/cluster_mdb"
  vpc_id    = module.vpc.vpc_id
  mdb_name  = "${local.name_prefix}-${var.mdb_name}"
  zone      = module.vpc.subnet_zone[0]
  subnet_id = module.vpc.subnet_id[0]
}

# создание базы данных в кластере MDB
module "database_mdb" {
  source      = "./modules/database_mdb"
  cluster_id  = module.cluster_mdb.cluster_id
  db_name     = "${local.name_prefix}-${var.database_mdb_name}"
  db_user     = var.database_mdb_user
  db_password = var.database_mdb_password
}

# создание registry
module "registry" {
  source        = "./modules/registry"
  registry_name = "${local.name_prefix}-${var.registry_name}"
}
