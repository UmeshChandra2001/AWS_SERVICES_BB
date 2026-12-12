resource "aws_lb" "BB_ALB" {
  name               = "BB-ALB"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.security_group_id]
  subnets            = var.public_subnet_ids

  tags = {
    Name = "BB-ALB"
  }
}

resource "aws_lb_target_group" "BB_ALB_TG" {
  name     = "BB-ALB-TG"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
    protocol            = "HTTP"
    matcher             = "200"
  }

  tags = {
    Name = "BB-ALB-TG"
  }
}

resource "aws_lb_listener" "BB_ALB_Listener" {
  load_balancer_arn = aws_lb.BB_ALB.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.BB_ALB_TG.arn
  }
}