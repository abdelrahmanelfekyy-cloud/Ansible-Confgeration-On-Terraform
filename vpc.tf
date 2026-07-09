resource "aws_vpc" "vpc1" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags                 = { Name = "vpc1" }
}

# --- Public Subnets ---
resource "aws_subnet" "public_1" {
  vpc_id                  = aws_vpc.vpc1.id
  cidr_block              = var.public_subnet_cidrs[0]
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true
  tags                    = { Name = "vpc1-public-1" }
}

resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.vpc1.id
  cidr_block              = var.public_subnet_cidrs[1]
  availability_zone       = var.availability_zones[1]
  map_public_ip_on_launch = true
  tags                    = { Name = "vpc1-public-2" }
}

# --- Private Subnets ---
resource "aws_subnet" "private_1" {
  vpc_id            = aws_vpc.vpc1.id
  cidr_block        = var.private_subnet_cidrs[0]
  availability_zone = var.availability_zones[0]
  tags              = { Name = "vpc1-private-1" }
}

resource "aws_subnet" "private_2" {
  vpc_id            = aws_vpc.vpc1.id
  cidr_block        = var.private_subnet_cidrs[1]
  availability_zone = var.availability_zones[1]
  tags              = { Name = "vpc1-private-2" }
}

# --- Internet Gateway (For Public Subnets) ---
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc1.id
  tags   = { Name = "vpc1-igw" }
}

# --- Public Routing Setup ---
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc1.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = { Name = "vpc1-public-rt" }
}

resource "aws_route_table_association" "public_1" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_2" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public_rt.id
}

# --- NAT Gateway Setup (Allows Private Subnets to download packages) ---
resource "aws_eip" "nat_eip" {
  domain     = "vpc"
  depends_on = [aws_internet_gateway.igw]
  tags       = { Name = "vpc1-nat-eip" }
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_1.id # توضع في الـ Public subnet لتتصل بالإنترنت
  tags          = { Name = "vpc1-nat-gw" }
}

# --- Private Routing Setup ---
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.vpc1.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id # توجيه ترافيك الإنترنت عبر الـ NAT
  }
  tags = { Name = "vpc1-private-rt" }
}

resource "aws_route_table_association" "private_1" {
  subnet_id      = aws_subnet.private_1.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_2" {
  subnet_id      = aws_subnet.private_2.id
  route_table_id = aws_route_table.private_rt.id
}