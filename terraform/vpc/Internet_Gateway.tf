resource "aws_internet_gateway" "BB_IGW" {
    vpc_id = aws_vpc.BB_VPC.id
    tags = {
        Name = "BB_IGW"
    }
}