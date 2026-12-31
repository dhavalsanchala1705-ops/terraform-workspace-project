resource "aws_key_pair" "dev_key_pair" {
    key_name = "dev-key-pair"
    public_key = file("D:/infra-app/terr-ssh-key.pub")
}

resource "aws_vpc_default" "dev_vpc" {
    tags = {
        Name = "dev-vpc"
    }
}

resource "aws_security_group" "dev_security_group" {
    vpc_id =aws_vpc_default.dev_vpc.id
    name = "dev-security-group"
    description = "Security group for dev EC2 instance"
    tags ={
        Environment = "dev"
    }
    ingress {
        from_port =22
        to_port = 22
        protocol ="tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port = 80
        to_port = 80
        protocol ="tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
    }
}

resource "aws_instance" "dev_ec2_instance" {
    ami = var.ami_id
    instance_type = var.instance_type
    key_name = aws_key_pair.dev_key_pair.key_name
    security_groups = [aws_security_group.dev_security_group.name]

    tags = {
        Name = "dev-ec2-instance"
        Environment = "dev"
    }
    root_block_device {
        volume_size = 8
        volume_type = "gp2"
    }
}