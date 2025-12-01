resource "aws_vpc" "yelp_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name      = "yelp-vpc"
    CreatedBy = var.created_by
  }
}

resource "aws_subnet" "yelp_subnet" {
  vpc_id                  = aws_vpc.yelp_vpc.id
  cidr_block              = var.subnet_cidr
  availability_zone       = "us-east-2a"
  map_public_ip_on_launch = true

  tags = {
    Name      = "yelp-subnet"
    CreatedBy = var.created_by
  }
}

resource "aws_internet_gateway" "yelp_igw" {
  vpc_id = aws_vpc.yelp_vpc.id

  tags = {
    Name      = "yelp-igw"
    CreatedBy = var.created_by
  }
}

resource "aws_route_table" "yelp_route_table" {
  vpc_id = aws_vpc.yelp_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.yelp_igw.id
  }

  tags = {
    Name      = "yelp-route-table"
    CreatedBy = var.created_by
  }
}

resource "aws_route_table_association" "yelp_route_assoc" {
  subnet_id      = aws_subnet.yelp_subnet.id
  route_table_id = aws_route_table.yelp_route_table.id
}

resource "aws_security_group" "yelp_sg" {
  name        = "yelp-emr-sg"
  description = "Allow SSH and EMR ports"
  vpc_id      = aws_vpc.yelp_vpc.id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  ingress {
    description = "Allow EMR traffic"
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "yelp-emr-sg"
    CreatedBy = var.created_by
  }
}