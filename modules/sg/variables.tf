variable "sg_name" {
  type        = string
  description = "Name of the security group"
}

variable "network_id" {
  type        = string
  description = "ID of the VPC network"
}

variable "ingress_rules" {
  description = "Список входящих правил"
  type = list(object({
    description    = string
    port           = number
    protocol       = optional(string, "TCP")
    v4_cidr_blocks = optional(list(string), ["0.0.0.0/0"])
  }))
  default = [
    { description = "SSH", port = 22 },
    { description = "HTTP", port = 80 },
    { description = "HTTPS", port = 443 },
  ]
}

variable "egress_rules" {
  description = "Список исходящих правил"
  type = list(object({
    description    = string
    protocol       = string
    from_port      = optional(number, 0)
    to_port        = optional(number, 65535)
    v4_cidr_blocks = optional(list(string), ["0.0.0.0/0"])
  }))
  default = [
    {
      description = "Permit ANY"
      protocol    = "ANY"
    }
  ]
}
