# Pin terraform and aws provider
terraform {
  required_version = ">= 1.13.0"
  required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
      }
  }
}

# Selects AWS and a default region for all resources in this project.
provider "aws" {
  region = "us-east-1"
}

#Looks up the latest Amazon Linux 2 AMI owned by AWS in this region (no cost to query).
data "aws_ami" "al2" {
  most_recent = true
  owners = ["amazon"]
  filter {
    name = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
  filter {
    name = "architecture"
    values = ["x86_64"]
  }
  filter {
  name = "virtualization-type"
  values = ["hvm"]
  }
}

# Creates one small EC2 instance using the AMI found above.
resource "aws_instance" "demo" {
ami = data.aws_ami.al2.id         # Use the latest Amazon Linux 2 image
instance_type = "t3.micro"        # Free-tier eligible and budget-friendly
#Optional: ensure a public IP is assigned in default VPC subnets.
 associate_public_ip_address = true
 tags = {
  Name = "terraform-demo"
  Env = "dev"
 }
}

# Shows essential info when the instance is created
output "instance_id" {
  description = "The EC3 instance ID"
  value = aws_instance.demo.id
}
output "public_ip" {
  description = "Public IPv4 address (may be null in private-only subnets)"
  value = aws_instance.demo.public_ip
}
