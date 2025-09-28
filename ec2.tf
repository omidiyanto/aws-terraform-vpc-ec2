resource "aws_key_pair" "ssh_key" {
  key_name   = "ssh-key"
  public_key = file("./my-ssh-key.pub")
}

data "aws_ami" "ubuntu24_04" {
  most_recent      = true
  owners           = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-*-24.04-amd64-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "my-ec2" {
  ami           = data.aws_ami.ubuntu24_04.id
  instance_type = var.ec2_instance_type
  subnet_id = aws_subnet.my-subnet.id
  availability_zone = var.subnet_az
  associate_public_ip_address = true
  key_name = aws_key_pair.ssh_key.key_name
  vpc_security_group_ids = [
    aws_security_group.ssh.id,
    aws_security_group.http.id,
    aws_security_group.https.id
  ]
  user_data_base64 = base64encode(file("${path.module}/scripts/install_docker_nginx.sh"))
  tags = {
    Name = "MY-VIRTUAL-MACHINE"
  }
}