resource "aws_vpc" "CloudLab-VPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    Name    = "CloudLab-VPC"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_internet_gateway" "CloudLab-IGW" {
  vpc_id = aws_vpc.CloudLab-VPC.id
  tags = {
    Name    = "CloudLab-IGW"
    Env     = "Production"
    Project = "CloudLab"
  }
}