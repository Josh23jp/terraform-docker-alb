variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI for the EC2 instance"
  type        = string
  default     = "ami-0c02fb55956c7d316"
}

variable "docker_image" {
  description = "Docker image to run on EC2"
  type        = string
  default     = "josh23jp/flask-demo"
}

variable "key_name" {
  description = "SSH key pair for EC2"
  type        = string
  default     = "Terra-key"
}