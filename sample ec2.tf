terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  region = "ap-south-1"
}

# Create EC2 Instance
resource "aws_instance" "my_ec2" {
  ami                    = "ami-xxxxxxxxxxxxxxxxx"
  instance_type          = "t3.micro"
  subnet_id              = "subnet-xxxxxxxx"
  vpc_security_group_ids = ["sg-xxxxxxxx"]
  key_name               = "my-keypair"

  associate_public_ip_address = true

  tags = {
    Name = "Terraform-EC2"
  }
}






resource "aws_security_group" "web_sg" {
  name        = "terraform-web-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = "vpc-xxxxxxxx"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["YOUR_PUBLIC_IP/32"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-SG"
  }
}



Then replace the EC2 security group reference with:
vpc_security_group_ids = [
  aws_security_group.web_sg.id
]



