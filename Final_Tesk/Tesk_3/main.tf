data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "datacenter-instance" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"

  tags = {
    Name = "datacenter-ec2-t2q4"
  }
}

resource "aws_eip" "datacenter-eip" {
  instance = aws_instance.web.id
  domain   = "vpc"
  tags = {
    Name = "datacenter-eip-t2q4"
  }
}

resource "aws_eip_association" "eip_assoc" {
  instance_id   = aws_instance.datacenter-instance.id
  allocation_id = aws_eip.datacenter-eip.id
}