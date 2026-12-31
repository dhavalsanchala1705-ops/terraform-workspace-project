variable "ec2_instance" {
    description = "prd ec2 instance"

    type = map(object({
        ami_id = string
        instance_type = string
    }))

    default ={
        "prd-web-1" = { 
            ami_id = "ami-0f65bf021ed19be40"
            instance_type = "t3.small"
            
        }
        "prd-web-2" = {
            ami_id = "ami-0f65bf021ed19be40"
            instance_type = "t3.small"
        }
            
    }
}

variable "environment" {
    type = string
    description = "prd environment"
    default = "prd"
}

variable "db_username" {
    type = string
    description = "prd database username"
    sensitive = true
}

variable "db_password" {
    type = string
    description = "prd database password"
    sensitive = true
}