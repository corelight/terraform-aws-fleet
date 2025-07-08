# ALB Security Group - Internet-facing
data "aws_vpc" "selected" {
  id = var.vpc_id
}

resource "aws_security_group" "alb_security_group" {
  name   = var.fleet_alb_security_group_name
  vpc_id = var.vpc_id

  # Allow outbound traffic to instances
  egress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    cidr_blocks = [data.aws_vpc.selected.cidr_block]
  }

  # Allow inbound HTTPS from internet
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.fleet_alb_security_group_name
  }
}

# Instance Security Group - Internal
resource "aws_security_group" "instance_security_group" {
  name   = var.fleet_instance_security_group_name
  vpc_id = var.vpc_id

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow HTTPS from ALB
  ingress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_security_group.id]
  }

  # Allow Fleet API access from internet (direct access)
  ingress {
    from_port   = 1443
    to_port     = 1443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow admin access from your IP
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["${chomp(data.http.local_ip.response_body)}/32"]
  }

  tags = {
    Name = var.fleet_instance_security_group_name
  }
}