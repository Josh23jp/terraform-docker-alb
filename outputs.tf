output "server_public_ip" {
  value = module.docker_server.public_ip
}

output "load_balancer_dns" {
  value = aws_lb.docker_alb.dns_name
}