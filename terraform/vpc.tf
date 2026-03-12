#Creating VPC

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "reliability-engineering-vpc"
  }
}

#AWS Subnet 

resource "aws_subnet" "public_subnet" {

  vpc_id = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  #Assign Public IPs To Instances On Startup

  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}