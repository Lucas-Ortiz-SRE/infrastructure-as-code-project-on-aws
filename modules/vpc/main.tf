#########################################################
# VPC
#########################################################
resource "aws_vpc" "vpc" {
  cidr_block = var.cidr_block

  enable_dns_support = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames

  assign_generated_ipv6_cidr_block = var.assign_generated_ipv6_cidr_block


  tags = {
    Name = "${var.project_name}-${var.environment}-vpc"
  }
}

#########################################################
# DHCP Options
#########################################################
resource "aws_vpc_dhcp_options" "vpc_dhcp_options" {
  domain_name                       = "${data.aws_region.current.name}.compute.internal"
  domain_name_servers               = ["8.8.8.8", "8.8.4.4"]
  ntp_servers                       = ["127.0.0.1"]

  tags = {
    Name = "${var.project_name}-${var.environment}-dhcp"
  }
}

resource "aws_vpc_dhcp_options_association" "vpc_dhcp_options_association" {
  vpc_id          = aws_vpc.vpc.id
  dhcp_options_id = aws_vpc_dhcp_options.vpc_dhcp_options.id
}

#########################################################
# Internet Gateway
#########################################################
resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "${var.project_name}-${var.environment}-igw"
  }
}
