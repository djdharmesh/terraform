resource "aws_lb" "CloudLab-ALB" {
  name               = "CloudLab-ALB"
  load_balancer_type = "application"
  security_groups    = [aws_security_group.CloudLab-alb-sg.id]

  subnets = [
    aws_subnet.subnet1.id,
    aws_subnet.subnet3.id,
  ]

  tags = {
    Name    = "CloudLab-ALB"
    Env     = "Production"
    Project = "CloudLab"
  }
}

resource "aws_lb_target_group" "CloudLab-TG" {
  name     = "CloudLab-TG"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.CloudLab-VPC.id
}

resource "aws_lb_listener" "CloudLab-ALB-listener" {
  load_balancer_arn = aws_lb.CloudLab-ALB.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.CloudLab-TG.arn
  }
}

resource "aws_lb_target_group_attachment" "CloudLab-Prod-Websrv_attach" {
  target_group_arn = aws_lb_target_group.CloudLab-TG.arn
  target_id        = aws_instance.CloudLab-Prod-Websrv.id
  port             = 80
}

