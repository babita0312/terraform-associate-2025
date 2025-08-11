variable "tags" {
  type = map
  default = {
    Team = "prod-support"
  }
}

locals {
  default = {
    Team = "prod-support"
    CreationDate = "date-${formatdate("DD MMM YYYY", timestamp())}"
  }
}

resource "aws_security_group" "sg_01" {
  name = "app_firewall"
  tags = local.default
}

resource "aws_security_group" "sg_02" {
  name = "app_load"
  tags = local.default
}