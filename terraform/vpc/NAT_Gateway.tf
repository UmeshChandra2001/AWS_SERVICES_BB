resource "aws_nat_gateway" "BB-NATGW" {
  vpc_id     = aws_vpc.BB_VPC.id
  tags = {
    Name = "BB_NATGW"
  }
  availability_mode = "regional"
  connectivity_type = "public"
  depends_on = [aws_internet_gateway.BB_IGW]

}