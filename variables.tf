variable "aws_region" {
  description = "The AWS Region to be used"
  default = "us-west-2"
}

variable "vpc_name" {
  description = "The name of the VPC"
  default     = "my-vpc"
}

variable "subnet_name" {
  description = "The name of the Subnet"
  default     = "my-subnet"
}

variable "subnet_az" {
  description = "The name of the Subnet Availability Zone"
  default     = "us-west-2a"
}

variable "igw_name" {
  description = "The name of the Internet Gateway"
  default     = "my-igw"
}

variable "ec2_instance_type" {
  description = "The type of instance to be used"
  default     = "t3.micro"
}