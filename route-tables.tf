resource "aws_route_table" "CloudLab-Pub-RT" {
  vpc_id = aws_vpc.CloudLab-VPC.id

  tags = {
    Name = "CloudLab-Public-RT"
  }
}

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.CloudLab-Pub-RT.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.CloudLab-IGW.id
}

resource "aws_route_table" "CloudLab-Pvt-RT" {
  vpc_id = aws_vpc.CloudLab-VPC.id

  tags = {
    Name = "CloudLab-Pvt-RT"
  }
}

resource "aws_route" "private_nat_access" {
  route_table_id         = aws_route_table.CloudLab-Pvt-RT.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.CloudLab-NATGW.id
}

resource "aws_route_table_association" "assoc_1" {
  subnet_id      = aws_subnet.subnet1.id
  route_table_id = aws_route_table.CloudLab-Pub-RT.id
}

resource "aws_route_table_association" "assoc_3" {
  subnet_id      = aws_subnet.subnet3.id
  route_table_id = aws_route_table.CloudLab-Pub-RT.id
}

resource "aws_route_table_association" "assoc_2" {
  subnet_id      = aws_subnet.subnet2.id
  route_table_id = aws_route_table.CloudLab-Pvt-RT.id
}

resource "aws_route_table_association" "assoc_4" {
  subnet_id      = aws_subnet.subnet4.id
  route_table_id = aws_route_table.CloudLab-Pvt-RT.id
}