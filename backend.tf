terraform {
  backend "s3" {
    bucket         = "josh-terraform-docker-state"
    key            = "terraform-docker-ec2/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-docker-locks"
  }
}