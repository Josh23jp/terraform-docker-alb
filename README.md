# Terraform Docker EC2 Project

## Project Overview
This project uses Terraform to provision AWS infrastructure for a Dockerized web application. It creates an EC2 instance, installs and configures Docker automatically using user_data, and deploys a containerized Flask application.

An Application Load Balancer is placed in front of the EC2 instance to route incoming traffic and ensure the application is accessible through a public DNS endpoint. The project also uses an S3 backend with DynamoDB for remote state management and state locking.
## Architecture
User → Load Balancer → Listener → Target Group → EC2 → Docker → Container → Flask App
## Key Features
- Infrastructure as Code using Terraform
- Automated server provisioning and configuration with user_data
- Dockerized application deployment
- Application Load Balancer with health checks
- Scalable architecture design (ready for multiple EC2 instances)
- Remote state management with S3 and DynamoDB
## Technologies Used
- Terraform
- AWS EC2
- AWS Application Load Balancer (ALB)
- AWS S3 (Remote State)
- AWS DynamoDB (State Locking)
- Docker
- Flask
## How It Works
- Terraform provisions all AWS infrastructure.
- A security group allows inbound traffic on ports 22 (SSH) and 80 (HTTP).
- An EC2 instance is launched and configured using user_data.
- Docker is installed automatically on the EC2 instance.
- A Flask application is pulled and run inside a Docker container.
- The container maps port 5000 to port 80 on the EC2 instance.
- A target group registers the EC2 instance.
- A load balancer distributes traffic and performs health checks.
- A listener forwards incoming HTTP requests to the target group.
## How to Deploy
1. Clone the repository
2. Navigate into the project directory
3. Initialize Terraform:
   terraform init
4. Review the plan:
   terraform plan
5. Apply the infrastructure:
   terraform apply
6. Open the load balancer DNS in a browser
## What I Learned
- How to provision AWS infrastructure using Terraform
- How to structure Terraform projects using modules
- How load balancers distribute traffic and perform health checks
- How Docker containers run applications in isolated environments
- How to connect multiple AWS services into a working system
- How to debug Terraform errors and fix infrastructure issues