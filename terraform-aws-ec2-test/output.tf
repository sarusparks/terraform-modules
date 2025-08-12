output "public_ip" {
  value = module.backend.public_ip
}

output "private_ip" {
  value = module.backend.private_ip
}