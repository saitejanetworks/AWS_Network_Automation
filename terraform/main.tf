
provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "main_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "network-automation-vpc" }
}

resource "aws_subnet" "subnet_1" {
  vpc_id = aws_vpc.main_vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1a"
  tags = { Name = "subnet-monitoring" }
}

resource "aws_security_group" "allow_ssh_http" {
  vpc_id = aws_vpc.main_vpc.id
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 8000
    to_port = 8000
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "monitor_ec2" {
  ami = "ami-0c55b159cbfafe1f0" # Amazon Linux 2
  instance_type = "t2.micro"
  subnet_id = aws_subnet.subnet_1.id
  security_groups = [aws_security_group.allow_ssh_http.name]
  key_name = "my-key"
  tags = { Name = "monitor-agent" }
}

output "ec2_public_ip" {
  value = aws_instance.monitor_ec2.public_ip
}
