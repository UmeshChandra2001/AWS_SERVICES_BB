## Public Route Table

resource "aws_route_table" "BB_RT_PUB" {
  vpc_id = aws_vpc.BB_VPC.id
  tags = {
    Name = "BB_RT_PUB"
  }
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.BB_IGW.id
  }
}

## PUBLIC ROUTE TABLE ASSOCIATION
resource "aws_route_table_association" "BB_RT_PUB_Assoc_1" {
  subnet_id      = aws_subnet.BB_Public_Subnet_1.id
  route_table_id = aws_route_table.BB_RT_PUB.id
}

resource "aws_route_table_association" "BB_RT_PUB_Assoc_2" {
  subnet_id      = aws_subnet.BB_Public_Subnet_2.id
  route_table_id = aws_route_table.BB_RT_PUB.id
}


## PRIVATE ROUTE TABLE

resource "aws_route_table" "BB_RT_PVT" {
  vpc_id = aws_vpc.BB_VPC.id
  tags = {
    Name = "BB_RT_PVT"
  }
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.BB-NATGW.id
  }
}

## PRIVATE ROUTE TABLE ASSOCIATION

resource "aws_route_table_association" "BB_RT_PVT_Assoc_1" {
  subnet_id      = aws_subnet.BB_Private_Subnet_1.id
  route_table_id = aws_route_table.BB_RT_PVT.id
}

resource "aws_route_table_association" "BB_RT_PVT_Assoc_2" {
  subnet_id      = aws_subnet.BB_Private_Subnet_2.id
  route_table_id = aws_route_table.BB_RT_PVT.id
}

resource "aws_route_table_association" "BB_RT_PVT_Assoc_3" {
  subnet_id      = aws_subnet.BB_Private_Subnet_3.id
  route_table_id = aws_route_table.BB_RT_PVT.id
}