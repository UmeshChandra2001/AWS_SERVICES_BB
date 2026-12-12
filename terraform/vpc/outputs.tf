output "vpc_id" {
  value = aws_vpc.BB_VPC.id
}

output "public_subnet_ids" {
  value = [
    aws_subnet.BB_Public_Subnet_1.id,
    aws_subnet.BB_Public_Subnet_2.id
  ]
}

output "private_subnet_ids" {
  value = [
    aws_subnet.BB_Private_Subnet_1.id,
    aws_subnet.BB_Private_Subnet_2.id,
    aws_subnet.BB_Private_Subnet_3.id
  ]
}

output "security_group_id" {
  value = aws_security_group.BB_ALB_SG.id
}