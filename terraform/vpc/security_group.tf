resource "aws_security_group" "BB_ALB_SG" {
  name        = "BB_ALB_SG"
  description = "Security group for BB ALB"
  vpc_id      = aws_vpc.BB_VPC.id

  ingress {
    description = "Allow HTTP traffic from anywhere"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}