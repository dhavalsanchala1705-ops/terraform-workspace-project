resource "aws_key_pair" "test_key_pair" {
    key_name = "test-key-pair"
    public_key = file("D:/infra-app/terr-ssh-key.pub")
}

resource "aws_default_vpc" "test_vpc" {
    tags = {
        Name = "test-vpc"
    }
}

resource "aws_security_group" "test_security_group" {
    vpc_id =aws_default_vpc.test_vpc.id
    name = "test-security-group"
    description = "Security group for test EC2 instance"
    tags ={
        Environment = "test"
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

resource "aws_instance" "test_ec2_instance" {
    ami = var.ami_id
    instance_type = var.instance_type
    key_name = aws_key_pair.test_key_pair.key_name
    security_groups = [aws_security_group.test_security_group.name]

    tags = {
        Name = "test-ec2-instance"
        Environment = "test"
    }
    root_block_device {
        volume_size = 8
        volume_type = "gp2"
    }
}