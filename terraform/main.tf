terraform {

  required_version = ">= 1.6"

  required_providers {

    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

  }

}


provider "aws" {

  region = var.aws_region

}


#
# Ubuntu 24.04 LTS AMI
#

data "aws_ami" "ubuntu" {

  most_recent = true

  owners = [
    "099720109477"
  ]


  filter {

    name = "name"

    values = [
      "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
    ]

  }


  filter {

    name = "virtualization-type"

    values = [
      "hvm"
    ]

  }

}



#
# Security Group
#

resource "aws_security_group" "wireguard" {


  name = "wireguard-gateway-sg"


  description = "Security group for WireGuard VPN Gateway"



  #
  # SSH access
  #

  ingress {

    description = "SSH"

    from_port = 22

    to_port = 22

    protocol = "tcp"


    cidr_blocks = [
      "0.0.0.0/0"
    ]

  }



  #
  # WireGuard VPN
  #

  ingress {

    description = "WireGuard VPN"

    from_port = 51820

    to_port = 51820

    protocol = "udp"


    cidr_blocks = [
      "0.0.0.0/0"
    ]

  }



  #
  # Internet access
  #

  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"


    cidr_blocks = [
      "0.0.0.0/0"
    ]

  }


  tags = {

    Name = "wireguard-security"

  }

}



#
# EC2 Instance
#

resource "aws_instance" "wireguard_gateway" {


  ami = data.aws_ami.ubuntu.id


  instance_type = var.instance_type


  key_name = var.key_name



  vpc_security_group_ids = [
    aws_security_group.wireguard.id
  ]



  root_block_device {

    volume_size = 20

    volume_type = "gp3"

  }



  tags = {

    Name = "wireguard-gateway"

    Project = "devops-hybrid-lab"

  }


}
