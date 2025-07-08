# Use current external IP for full Fleet access via SG
data "http" "local_ip" {
  url = "https://ipv4.icanhazip.com"
}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_ami" "ubuntu_ami" {
  owners      = [var.aws_ami_owner]
  most_recent = true
  filter {
    name   = "name"
    values = [var.aws_ami_name]
  }
}
