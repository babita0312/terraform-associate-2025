
resource "aws_iam_user" "dev" {
  name = "bthakur-dev-user"
}

resource "aws_security_group" "prod" {
  name        = "bthakur-prod-sg"
  description = "Security group for production environment" 
  
}

resource "aws_vpc_security_group_ingress_rule" "main1" {
  security_group_id = aws_security_group.prod.id
  cidr_ipv4         = "10.0.0.0/8"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "main2" {
  security_group_id = aws_security_group.prod.id
  cidr_ipv4         = "10.0.0.0/8"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}