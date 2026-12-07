locals {
  subnet_layout = {
    a = {
      availability_zone = "eu-west-1a"
      public_cidr       = "10.42.1.0/24"
      private_cidr      = "10.42.11.0/24"
    }
    b = {
      availability_zone = "eu-west-1b"
      public_cidr       = "10.42.2.0/24"
      private_cidr      = "10.42.12.0/24"
    }
  }
}

resource "aws_subnet" "public" {
  for_each = local.subnet_layout

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.public_cidr
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-${var.environment}-public-${each.key}"
    Tier = "public"
  }
}

resource "aws_subnet" "private" {
  for_each = local.subnet_layout

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.private_cidr
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-${var.environment}-private-${each.key}"
    Tier = "private"
  }
}