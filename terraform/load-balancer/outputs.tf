output "target_group_arn" {
  value = aws_lb_target_group.BB_ALB_TG.arn
}

output "alb_dns_name" {
  value = aws_lb.BB_ALB.dns_name
}