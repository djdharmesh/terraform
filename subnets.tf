data "aws_availability_zones" "AZs" {
  state = "available"
}

resource "aws_subnet" "subnet1" {
  vpc_id            = aws_vpc.CloudLab-VPC.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, 1)
  availability_zone = data.aws_availability_zones.AZs.names[0]

  tags = {
    Name    = "CloudLab-Subnet1"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_subnet" "subnet2" {
  vpc_id            = aws_vpc.CloudLab-VPC.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, 2)
  availability_zone = data.aws_availability_zones.AZs.names[0]

  tags = {
    Name    = "CloudLab-Subnet2"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_subnet" "subnet3" {
  vpc_id            = aws_vpc.CloudLab-VPC.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, 3)
  availability_zone = data.aws_availability_zones.AZs.names[1]

  tags = {
    Name    = "CloudLab-Subnet3"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_subnet" "subnet4" {
  vpc_id            = aws_vpc.CloudLab-VPC.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, 4)
  availability_zone = data.aws_availability_zones.AZs.names[1]

  tags = {
    Name    = "CloudLab-Subnet4"
    Env     = "Production"
    Project = "CloudLab"
  }
}