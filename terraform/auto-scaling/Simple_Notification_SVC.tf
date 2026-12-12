# ==========================================
# SNS Topic for ASG Notifications
# ==========================================

resource "aws_sns_topic" "BB_ASG_SNS_Topic" {
  name = "BB_ASG_SNS_Topic"
}

# ==========================================
# SNS Topic Subscription (Email)  
# ==========================================
resource "aws_sns_topic_subscription" "BB_ASG_SNS_Subscription" {
  topic_arn = aws_sns_topic.BB_ASG_SNS_Topic.arn
  protocol  = "email"
  endpoint  = "pvuchandra2001@gmail.com"

}

# ==========================================
# Auto Scaling Group Notification Configuration
# ==========================================
resource "aws_autoscaling_notification" "BB_ASG_Notification" {
  group_names = [aws_autoscaling_group.BB_ASG.name]
  topic_arn   = aws_sns_topic.BB_ASG_SNS_Topic.arn
  notifications = [
    "autoscaling:EC2_INSTANCE_LAUNCH",
    "autoscaling:EC2_INSTANCE_TERMINATE",
    "autoscaling:EC2_INSTANCE_LAUNCH_ERROR",
    "autoscaling:EC2_INSTANCE_TERMINATE_ERROR"
  ]
}


