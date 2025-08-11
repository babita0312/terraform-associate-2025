resource "aws_security_group" "sg-team" {
  name = "bthakur-sg-id"
}

resource "aws_vpc_security_group_ingress_rule" "sg-rules" {
  security_group_id = aws_security_group.sg-team.id
  cidr_ipv4         = "${data.terraform_remote_state.vpc.outputs.eip_address}/32"  # this should be the EIP address from the networking team. the data source will fetch it
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}