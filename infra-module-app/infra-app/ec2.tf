resource "aws_key_pair" "my_key" {
  key_name   = "${var.env}-infra-app-key"
  public_key = file("infra-key-ec2.pub")

  tags = {
    Environment = var.env
  }
}

data "aws_vpc" "default" {
  filter {
    name   = "isDefault"
    values = ["true"]
  }
}

resource "aws_security_group" "my_security" {
  name        = "${var.env}-infra-app-sg"
  description = "This will add a TF generated security group"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "ssh open"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP open"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "All Access Outbound"
  }

  tags = {
    Name = "${var.env}-infra-app-sg"
  }
}

resource "aws_subnet" "my_subnet" {
  vpc_id                  = data.aws_vpc.default.id
  cidr_block              = var.cidr_block
  availability_zone       = "us-east-2a"
  map_public_ip_on_launch = true
}

resource "aws_instance" "my_instance" {
  count = var.instance_count

  depends_on = [aws_security_group.my_security, aws_key_pair.my_key]

  key_name               = aws_key_pair.my_key.key_name
  subnet_id              = aws_subnet.my_subnet.id
  vpc_security_group_ids = [aws_security_group.my_security.id]
  instance_type          = var.instance_type
  ami                    = var.ami_id

  root_block_device {
    volume_size = var.env == "prod" ? 20 : 10
    volume_type = "gp3"
  }

  tags = {
    Name        = "${var.env}-infra-app-instance"
    Environment = var.env
  }
}
