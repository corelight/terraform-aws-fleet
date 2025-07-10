data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_route53_zone" "selected" {
  name = var.route53_zone_name
}

data "aws_vpc" "selected" {
  id = var.vpc_id
}

data "aws_ami" "ubuntu_ami" {
  owners      = [var.aws_ami_owner]
  most_recent = true
  filter {
    name   = "name"
    values = [var.aws_ami_name]
  }
}
