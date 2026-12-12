resource "aws_subnet" "BB_Public_Subnet_1" {
  vpc_id            = aws_vpc.BB_VPC.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-2a"
    tags = {
        Name = "BB_Public_Subnet_1"
    }
    map_public_ip_on_launch = true
}

resource "aws_subnet" "BB_Public_Subnet_2" {
  vpc_id            = aws_vpc.BB_VPC.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-south-2b"
    tags = {
        Name = "BB_Public_Subnet_2"
    }
    map_public_ip_on_launch = true
}

resource "aws_subnet" "BB_Private_Subnet_1" {
  vpc_id            = aws_vpc.BB_VPC.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "ap-south-2a"
    tags = {
        Name = "BB_Private_Subnet_1"
    }
    map_public_ip_on_launch = false
}

resource "aws_subnet" "BB_Private_Subnet_2" {
  vpc_id            = aws_vpc.BB_VPC.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "ap-south-2b"
    tags = {
        Name = "BB_Private_Subnet_2"
    }
    map_public_ip_on_launch = false
}

resource "aws_subnet" "BB_Private_Subnet_3" {
  vpc_id            = aws_vpc.BB_VPC.id
  cidr_block        = "10.0.5.0/24"
  availability_zone = "ap-south-2c"
    tags = {
        Name = "BB_Private_Subnet_3"
    }
    map_public_ip_on_launch = false
}