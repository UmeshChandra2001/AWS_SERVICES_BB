resource "aws_vpc" "BB_VPC" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = {
    Name = "Blood_Bank_VPC"
  }
  
}