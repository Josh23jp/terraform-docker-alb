variable "ami_id" {}
variable "instance_type" {}
variable "docker_image" {}

variable "key_name" {
  description = "SSH key pair name"
  type        = string
}