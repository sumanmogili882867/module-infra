output "vpc_id" {
    value = aws_vpc.vpc.id
}
output "vpc_cidr_block" {
    value = aws_vpc.vpc.cidr_block
}
output "vpc_name" {
    value = aws_vpc.vpc.tags["Name"]
}
output "public_subnet_ids" {
    value = [for subnet in aws_subnet.public_subnet : subnet.id]
}
output "public_subnet_cidr_blocks" {
    value = [for subnet in aws_subnet.public_subnet : subnet.cidr_block]
}
output "private_subnet_ids" {
    value = [for subnet in aws_subnet.private_subnet : subnet.id]
}
output "private_subnet_cidr_blocks" {
    value = [for subnet in aws_subnet.private_subnet : subnet.cidr_block]
}
output "public_subnet_names" {
    value = [for subnet in aws_subnet.public_subnet : subnet.tags["Name"]]
}
output "private_subnet_names" {
    value = [for subnet in aws_subnet.private_subnet : subnet.tags["Name"]]
}