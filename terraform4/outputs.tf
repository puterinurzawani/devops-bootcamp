output "rackula_url" {
  value = "http://${module.my_server_public.public_ip}:8080"
}

output "server_ip_public" {
  value = module.my_server_public.public_ip
}

output "server_id" {
  value = module.my_server_public.id
}

output "ssm_command" {
  value = "aws ssm start-session --target ${module.my_server_public.id}"
}
