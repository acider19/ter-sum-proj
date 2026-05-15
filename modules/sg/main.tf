resource "yandex_vpc_security_group" "vm_sg" {
  name       = var.sg_name
  network_id = var.network_id

  dynamic "ingress" {
    for_each = var.ingress_rules
    content {
      description    = ingress.value.description
      protocol       = ingress.value.protocol
      port           = ingress.value.port
      v4_cidr_blocks = ingress.value.v4_cidr_blocks
    }
  }

  dynamic "egress" {
    for_each = var.egress_rules
    content {
      description    = egress.value.description
      protocol       = egress.value.protocol
      from_port      = egress.value.from_port
      to_port        = egress.value.to_port
      v4_cidr_blocks = egress.value.v4_cidr_blocks
    }
  }
}
