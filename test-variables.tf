variable "ami_id" {
    description  = "ami id for ec2 instance"
    default = "ami-0f65bf021ed19be40"
}

variable "instance_type" {
    default = "t3.micro"
    description = "Instance type for EC2 instance"
}