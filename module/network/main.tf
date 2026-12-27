resource "aws_vpc" "vpc" {
    cidr_block = var.vpc_cidr_block
    region = var.provider_region
    tags = {
        Name = var.vpc_name
    }
  
}
locals {
  public_subnet_az = {
    for idx, name in keys(var.public_subnets) :
    name => var.availability_zones[idx % length(var.availability_zones)]
  }
}
# public subents
resource "aws_subnet" "public_subnet" {
    for_each = var.public_subnets
    vpc_id = aws_vpc.vpc.id
    cidr_block = each.value
    availability_zone = local.public_subnet_az[each.key]
    tags = {
        Name = "${var.environment}-${each.key}-${local.public_subnet_az[each.key]}"
        environment = var.environment
        tier = "frontend"
    }
}
locals {
  private_subnet_az = {
    for idx, name in keys(var.private_subnets) :
    name => var.availability_zones[idx % length(var.availability_zones)]
  }
}

#private subnets for back end 
resource "aws_subnet" "private_subnet" {
    for_each = var.private_subnets
    vpc_id = aws_vpc.vpc.id
    cidr_block = each.value
    availability_zone = local.private_subnet_az[each.key]
    tags = {
        Name = "${var.environment}-${each.key}-${local.private_subnet_az[each.key]}"
        environment = var.environment
        tier = "backend"
    }
       
}

#route table for public subnets
resource "aws_route_table" "public_route_table" {
    vpc_id = aws_vpc.vpc.id
    tags = {
        Name = "${var.environment}-${var.public_route_table_name}"
        environment = var.environment
    }
}

#associate public subnets with the route table
resource "aws_route_table_association" "public_route_table_association" {
    for_each = aws_subnet.public_subnet
    subnet_id = each.value.id
    route_table_id = aws_route_table.public_route_table.id
}
# public routes for the public route table
resource "aws_route" "public_route" {
    depends_on = [aws_internet_gateway.igw]
    route_table_id = aws_route_table.public_route_table.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
}


#internet gateway for public subnets
resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.vpc.id
    tags = {
        Name = "${var.environment}-${var.internet_gateway_name}"
        environment = var.environment
    }
}

# routetable for private access for private vms 
resource "aws_route_table" "private_route_table" {
    vpc_id = aws_vpc.vpc.id
    tags = {
        Name = "${var.environment}-${var.NAT_gateway_name}"
        environment = var.environment
    }
}

resource "aws_route_table_association" "route_SA" {
    route_table_id = aws_route_table.private_route_table.id
    for_each = aws_subnet.private_subnet
    subnet_id = each.value.id
    
  
}

resource "aws_route" "private_routes" {
  depends_on = [aws_nat_gateway.NAT_Gateway]
    route_table_id = aws_route_table.private_route_table.id
    destination_cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.NAT_Gateway.id
}
resource "aws_nat_gateway" "NAT_Gateway" {
    allocation_id = aws_eip.ElasticIp-Nat.id
    subnet_id = values(aws_subnet.public_subnet)[0].id
    tags = {
      Name = "${var.NAT_gateway_name}-${var.environment}"
    }
    depends_on = [
      aws_internet_gateway.igw
    ]
    }
resource "aws_eip" "ElasticIp-Nat" {
  domain = "vpc"

  tags = {
    Name = "${var.environment}-nat-eip"
  }
  
}

  
