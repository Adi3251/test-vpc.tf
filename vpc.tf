resource "aws_vpc" "my_vpc" {
    cidr_block  = var.vpc_cidr_block
}
resource "aws_internet_gateway" "my_igw" {
    vpc_id = aws_vpc.my_vpc.id
}

output "vpc_id" {
    value = aws_vpc.my_vpc.id
}
