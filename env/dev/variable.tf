variable "provider_region" {
  type        = string
  description = "The AWS region for the provider"
}

variable "vpc_cidr_block" {
  type        = string
  description = "The CIDR block for the development VPC"
}

variable "vpc_name" {
  type        = string
  description = "The name tag for the VPC"
}

#availablity zones for the subnets
variable "availability_zones" {
  type        = list(string)
  description = "A list of availability zones for the subnets."
}
variable "environment" {
  type        = string
  description = "The environment for the VPC"
}

#public subnets for the VPC
variable "public_subnets" {
  type        = map(string)
  description = "A list of subnet names & CIDR blocks for the subnets."
}

#private subnets for the VPC
variable "private_subnets" {
  type        = map(string)
  description = "A list of subnet names & CIDR blocks for the private subnets."
}

#route table for the VPC
variable "public_route_table_name" {
  type        = string
  description = "The name tag for the public route table."
}

#private route table for the VPC
variable "private_route_table_name" {
  type        = string
  description = "The name tag for the private route table."
}

variable "internet_gateway_name" {
  type        = string
  description = "for internet access to public sunets"

}
variable "NAT_gateway_name" {
  type        = string
  description = "for internet access to private sunets"

}


