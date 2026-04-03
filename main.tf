provider "aws" {
  region = var.aws_region
}

module "docker_server" {
  source = "./modules/ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  docker_image  = var.docker_image
  key_name      = var.key_name
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

resource "aws_lb_target_group" "docker_tg" {
  name     = "docker-target-group"
  port     = 80
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.default.id

  health_check {
    path = "/"
    port = "80"
  }
}

resource "aws_lb_target_group_attachment" "docker_attach" {
  target_group_arn = aws_lb_target_group.docker_tg.arn
  target_id        = module.docker_server.instance_id
  port             = 80
}

resource "aws_lb" "docker_alb" {
  name               = "docker-alb"
  load_balancer_type = "application"
  security_groups    = [module.docker_server.security_group_id]
  subnets            = data.aws_subnets.default.ids
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.docker_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.docker_tg.arn
  }
}