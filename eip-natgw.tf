resource "aws_eip" "natgw-eip" {
  domain = "vpc"

  tags = {
    Name    = "CloudLab-NATGW-ip"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_nat_gateway" "CloudLab-NATGW" {
  allocation_id = aws_eip.natgw-eip.id
  subnet_id     = aws_subnet.subnet1.id

  tags = {
    Name    = "CloudLab-NATGW"
    Env     = "Production"
    Project = "CloudLab"
  }
}