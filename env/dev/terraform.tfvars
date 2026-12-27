provider_region    = "ap-southeast-2"
vpc_cidr_block     = "10.0.0.0/16"
environment        = "dev"
vpc_name           = "dev1-vpc"
availability_zones = ["ap-southeast-2a", "ap-southeast-2b"]
public_subnets = {
  public_subnet1 = "10.0.1.0/24",
  public_subnet2 = "10.0.2.0/24"
}
private_subnets = {
  private_subnetfront1 = "10.0.3.0/24",
  private_subnetfront2 = "10.0.4.0/24",
  private_subnetback1  = "10.0.5.0/24",
  private_subnetback2  = "10.0.6.0/24"
}
public_route_table_name  = "public-rt"
private_route_table_name = "private-rt"
internet_gateway_name    = "igw"
NAT_gateway_name         = "Nat_Gateway"