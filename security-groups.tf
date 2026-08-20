resource "aws_security_group" "CloudLab-alb-sg" {
  name   = "CloudLab-alb-sg"
  vpc_id = aws_vpc.CloudLab-VPC.id
  tags = {
    Name    = "CloudLab-alb-sg"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_http_alb" {
  security_group_id = aws_security_group.CloudLab-alb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "allow_all_alb" {
  security_group_id = aws_security_group.CloudLab-alb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_security_group" "CloudLab-Prod-Websrv-sg" {
  name   = "CloudLab-Prod-Websrv-sg"
  vpc_id = aws_vpc.CloudLab-VPC.id
  tags = {
    Name    = "CloudLab-Prod-Websrv-sg"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_http_web" {
  security_group_id            = aws_security_group.CloudLab-Prod-Websrv-sg.id
  referenced_security_group_id = aws_security_group.CloudLab-alb-sg.id
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_web" {
  security_group_id = aws_security_group.CloudLab-Prod-Websrv-sg.id
  cidr_ipv4         = "${aws_instance.CloudLab-Prod-VPN.private_ip}/32"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all_web" {
  security_group_id = aws_security_group.CloudLab-Prod-Websrv-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_security_group" "CloudLab-Prod-VPN-sg" {
  name   = "CloudLab-Prod-VPN-sg"
  vpc_id = aws_vpc.CloudLab-VPC.id
  tags = {
    Name    = "CloudLab-Prod-VPN-sg"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_https_vpn" {
  security_group_id = aws_security_group.CloudLab-Prod-VPN-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_vpn" {
  security_group_id = aws_security_group.CloudLab-Prod-VPN-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_vpn" {
  security_group_id = aws_security_group.CloudLab-Prod-VPN-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 1557
  ip_protocol       = "udp"
  to_port           = 1557
}

resource "aws_vpc_security_group_egress_rule" "allow_all_vpn" {
  security_group_id = aws_security_group.CloudLab-Prod-VPN-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}