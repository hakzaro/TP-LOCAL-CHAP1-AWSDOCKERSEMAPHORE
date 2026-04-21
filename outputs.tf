output "instance_id" {
  description = "ID de l'instance EC2"
  value       = aws_instance.web.id
}

output "instance_public_ip" {
  description = "IP publique de l'instance EC2"
  value       = aws_instance.web.public_ip
}

output "ssh_command" {
  description = "Commande SSH pour se connecter à l'instance"
  value       = "ssh -i ${var.key_name}.pem ec2-user@${aws_instance.web.public_ip}"
}

output "semaphore_url" {
  description = "URL d'accès à Semaphore UI (attendre ~3 min après le apply)"
  value       = "http://${aws_instance.web.public_ip}"
}

output "semaphore_login" {
  description = "Identifiants Semaphore UI"
  value       = "Login: ${var.semaphore_admin_user} — voir variable semaphore_admin_password"
}
