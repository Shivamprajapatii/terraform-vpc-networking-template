# Get list of available Availability Zones (AZs)
data "aws_availability_zones" "available" {}

# -----------------------------
# VPC
# -----------------------------
resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    enable_dns_support = true
    enable_dns_hostnames = true

    tags = {
        Name = "prod-vpc"
    }
}

# -----------------------------
# Internet Gateway
# -----------------------------
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "prod-igw"
  }
}

# -----------------------------
# Public Subnets
# -----------------------------
resource "aws_subnet" "public" {
  count = length(var.public_subnets)

  vpc_id            = aws_vpc.main.id
  cidr_block        = var.public_subnets[count.index]
  availability_zone = var.azs_public[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "prod-public-subnet-${count.index + 1}"
  }
}


# -----------------------------
# Private Subnets
# -----------------------------
resource "aws_subnet" "private" {
  count = length(var.private_subnets)

  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnets[count.index]
  availability_zone = var.azs_private[count.index]

  tags = {
    Name = "prod-private-subnet-${count.index + 1}"
  }
}

# -----------------------------
# Private DB Subnets
# -----------------------------
resource "aws_subnet" "db" {
  count = length(var.db_subnets)

  vpc_id            = aws_vpc.main.id
  cidr_block        = var.db_subnets[count.index]
  availability_zone = var.azs_db[count.index]

  tags = {
    Name = "prod-db-subnet-${count.index + 1}"
  }
}

# -----------------------------
# Route Tables
# -----------------------------
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "public-rt"
  }
}

resource "aws_route_table" "private_app_rt" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "private-app-rt"
  }
}



resource "aws_route_table" "private_db_rt" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "private-db-rt"
  }
}

# Public Route → Internet
resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

# -----------------------------
# NAT Gateways (2 NATs)
# -----------------------------
resource "aws_eip" "nat" {
  count = 2
  
  tags = {
    Name = "nat-eip-${count.index + 1}"
  }
}

resource "aws_nat_gateway" "nat" {
  count = 2

  allocation_id = aws_eip.nat[count.index].id
  subnet_id     = element(aws_subnet.public[*].id, count.index)

  tags = {
    Name = "prod-nat-${count.index + 1}"
  }

  depends_on = [aws_internet_gateway.igw]
}


# -----------------------------
# Associate Subnets to Route Tables
# -----------------------------
resource "aws_route_table_association" "public_assoc" {
  count = length(aws_subnet.public)

  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "private_app_assoc" {
  count = length(aws_subnet.private)

  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private_app_rt.id
}

resource "aws_route_table_association" "db_assoc" {
  count = length(aws_subnet.db)

  subnet_id      = aws_subnet.db[count.index].id
  route_table_id = aws_route_table.private_db_rt.id
}


# -----------------------------
# Associate NAT to Route Tables
# -----------------------------
# Private DB Subnets → NAT #1 
resource "aws_route" "private_app_rt" {
   route_table_id = aws_route_table.private_app_rt.id
   destination_cidr_block = "0.0.0.0/0"

   nat_gateway_id = aws_nat_gateway.nat[0].id
}

# Private DB Subnets → NAT #2 (Optional)

resource "aws_route" "private_db_rt" {
   route_table_id =   aws_route_table.private_db_rt.id
    destination_cidr_block = "0.0.0.0/0"

    nat_gateway_id = aws_nat_gateway.nat[1].id
}