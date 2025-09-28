output "subnet_cidr" {
  value = aws_subnet.my-subnet.cidr_block
}

output "ec2_public_ip" {
  value = aws_instance.my-ec2.public_ip
}