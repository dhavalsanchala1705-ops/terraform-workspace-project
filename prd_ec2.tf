resource "aws_key_pair" "prd_key_pair" {
    key_name = "prd-key-pair"
    public_key = file("D:/infra-app/terr-ssh-key.pub")
}

resource "aws_default_vpc" "prd_vpc" {
    tags = {
        Name = "prd-vpc"
    }
}

resource "aws_security_group" "prd_security_group" {
    vpc_id =aws_default_vpc.prd_vpc.id
    name = "prd-security-group"
    description = "Security group for prd EC2 instance"
    tags ={
        Environment = "prd"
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

resource "aws_instance" "prd_ec2_instance" {
    for_each = var.ec2_instance
    ami = each.value.ami_id
    instance_type = each.value.instance_type
    key_name = aws_key_pair.prd_key_pair.key_name
    security_groups = [aws_security_group.prd_security_group.name]

    tags = {
        Name = each.key
        Environment = "prd"
    }
    root_block_device {
        volume_size = 8
        volume_type = "gp2"
    }
}