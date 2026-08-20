data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-6.1-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "CloudLab-Prod-Websrv" {
  ami                    = data.aws_ami.amazon_linux_2023.id
  instance_type          = "t3a.micro"
  subnet_id              = aws_subnet.subnet2.id
  vpc_security_group_ids = [aws_security_group.CloudLab-Prod-Websrv-sg.id]
  key_name               = "CloudLabs-Key-Pair"

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    delete_on_termination = true
  }

  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y httpd
    systemctl enable httpd
    systemctl start httpd
    echo "<html><head><title>Welcome</title></head><body><h1 style='text-align:center; margin-top:20%; font-family:sans-serif;'>Hare Krishna!</h1></body></html>" > /var/www/html/index.html
  EOF

  tags = {
    Name       = "CloudLab-Prod-Websrv"
    Env        = "Production"
    Project    = "CloudLab"
    Layer      = "App"
    Managed_By = "Workmates"
  }
}

resource "aws_instance" "CloudLab-Prod-VPN" {
  ami                    = data.aws_ami.amazon_linux_2023.id
  instance_type          = "t3a.micro"
  subnet_id              = aws_subnet.subnet1.id
  vpc_security_group_ids = [aws_security_group.CloudLab-Prod-VPN-sg.id]
  key_name               = "CloudLabs-Key-Pair"

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    delete_on_termination = true
  }

  user_data = <<-EOF
  #!/bin/bash
  dnf update -y

  # Add MongoDB repo
  tee /etc/yum.repos.d/mongodb-org.repo << 'REPO'
  [mongodb-org]
  name=MongoDB Repository
  baseurl=https://repo.mongodb.org/yum/amazon/2023/mongodb-org/8.0/x86_64/
  gpgcheck=1
  enabled=1
  gpgkey=https://pgp.mongodb.com/server-8.0.asc
  REPO

  # Add Pritunl repo
  tee /etc/yum.repos.d/pritunl.repo << 'REPO'
  [pritunl]
  name=Pritunl Repository
  baseurl=https://repo.pritunl.com/stable/yum/amazonlinux/2023/
  gpgcheck=1
  enabled=1
  gpgkey=https://raw.githubusercontent.com/pritunl/pgp/master/pritunl_repo_pub.asc
  REPO

  dnf -y update
  dnf -y install pritunl pritunl-openvpn wireguard-tools mongodb-org

  systemctl enable mongod pritunl
  systemctl start mongod pritunl
EOF

  tags = {
    Name       = "CloudLab-Prod-VPN"
    Env        = "Production"
    Project    = "CloudLab"
    Layer      = "VPN"
    Managed_By = "Workmates"
  }
}

resource "aws_eip" "CloudLab-Prod-VPN_eip" {
  instance = aws_instance.CloudLab-Prod-VPN.id
  domain   = "vpc"
  tags = {
    Name    = "CloudLab-Prod-VPN-ip"
    Env     = "Production"
    Project = "CloudLab"
  }
}

/*
resource "aws_ebs_volume" "CloudLab-Prod-Websrv-OSDisk" {
  availability_zone = aws_instance.CloudLab-Prod-Websrv.availability_zone
  size              = 8
  type              = "gp3"

  tags = {
    Name = "CloudLab-Prod-Websrv-OSDisk"
  }
}

resource "aws_volume_attachment" "CloudLab-Prod-Websrv-OSDisk_attach" {
  device_name = "/dev/xvda"
  volume_id   = aws_ebs_volume.CloudLab-Prod-Websrv-OSDisk.id
  instance_id = aws_instance.CloudLab-Prod-Websrv.id
}

resource "aws_ebs_volume" "CloudLab-Prod-VPN-OSDisk" {
  availability_zone = aws_instance.CloudLab-Prod-VPN.availability_zone
  size              = 8
  type              = "gp3"

  tags = {
    Name = "CloudLab-Prod-VPN-OSDisk"
  }
}

resource "aws_volume_attachment" "CloudLab-Prod-VPN-OSDisk_attach" {
  device_name = "/dev/xvda"
  volume_id   = aws_ebs_volume.CloudLab-Prod-VPN-OSDisk.id
  instance_id = aws_instance.CloudLab-Prod-VPN.id
}
*/

output "resolved_ami_id" {
  value = data.aws_ami.amazon_linux_2023.id
}

output "resolved_ami_root_size" {
  value = data.aws_ami.amazon_linux_2023.block_device_mappings[*].ebs["volume_size"]
}


