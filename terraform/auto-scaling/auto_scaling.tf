resource "aws_autoscaling_group" "BB_ASG" {
  name                      = "BB_ASG"
  max_size                  = 7
  min_size                  = 2
  desired_capacity          = 2
  vpc_zone_identifier       = var.private_subnet_ids
  target_group_arns         = [var.target_group_arn]
  health_check_type         = "ELB"
  health_check_grace_period = 120

  launch_template {
    id      = aws_launch_template.BB_LAUNCH_TEMPLATE.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "BB_ASG_Instance"
    propagate_at_launch = true
  }
}

resource "aws_autoscaling_policy" "BB_ASG_CPU_Scaling_Policy" {
  name                      = "BB_ASG_CPU_Scaling_Policy"
  autoscaling_group_name    = aws_autoscaling_group.BB_ASG.name
  policy_type               = "TargetTrackingScaling"
  estimated_instance_warmup = 30

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 50.0
  }
}