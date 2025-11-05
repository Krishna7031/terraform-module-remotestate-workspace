resource aws_key_pair my_key {
  key_name = "${var.env}-terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}

resource aws_default_vpc default {
  
}

resource aws_security_group my_security {
    name = "${var.env}-automate-sg"
    description = "This will add a TF generated security group"
    vpc_id = aws_default_vpc.default.id  #interpolation

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "ssh open"
    }
    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "HTTP open"
    }
    ingress {
        from_port = 8000
        to_port = 8000
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Flask App"
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "All Access Outbound"
    }

    tags = {
        name = "automate-sg"
    }
  
}
resource "aws_subnet" "my_subnet" {
  vpc_id                  = aws_default_vpc.default.id
  cidr_block              = "172.31.1.0/24"
  availability_zone       = "us-east-2a"
  map_public_ip_on_launch = true
}

resource "aws_instance" "my_instance" {
    for_each = tomap({
      dev = "t2.micro" ,
      prod = "t2.micro"
    })

    depends_on = [ aws_security_group.my_security , aws_key_pair.my_key ]

    key_name = aws_key_pair.my_key.key_name
    subnet_id = aws_subnet.my_subnet.id
    vpc_security_group_ids = [aws_security_group.my_security.id]
    instance_type = each.value
    ami = var.ec2_ami_id
    user_data = file("install_nginx.sh")

    root_block_device {
      volume_size = var.env == "prod" ? 20 : var.ec2_root_block_device_default_size
      volume_type = "gp3"
    }
    tags = {
      Name = each.key
    }
}