module "network" {
  source          = "../../module/network"
  environment     = var.environment
  provider_region = var.provider_region
  vpc_cidr_block  = var.vpc_cidr_block
  vpc_name        = var.vpc_name

  # availability_zones 
  availability_zones = var.availability_zones

  # public_subnets
  public_subnets = var.public_subnets


  # private_subnets
  private_subnets = var.private_subnets

  # public_route_table_name
  public_route_table_name = var.public_route_table_name
  # private_route_table_name
  private_route_table_name = var.private_route_table_name

  internet_gateway_name = var.internet_gateway_name
  NAT_gateway_name      = var.NAT_gateway_name
}