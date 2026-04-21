# ─────────────────────────────────────────
# Génération d'une paire de clés SSH
# ─────────────────────────────────────────
resource "tls_private_key" "key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "deployer" {
  key_name   = var.key_name
  public_key = tls_private_key.key.public_key_openssh
}

resource "local_file" "private_key" {
  content         = tls_private_key.key.private_key_pem
  filename        = "${path.module}/${var.key_name}.pem"
  file_permission = "0600"
}

# ─────────────────────────────────────────
# AMI Amazon Linux 2 (standard, pas ECS)
# ─────────────────────────────────────────
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ─────────────────────────────────────────
# Instance EC2 avec Docker + Semaphore + PostgreSQL
# ─────────────────────────────────────────
resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.deployer.key_name
  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = templatefile("${path.module}/user_data.sh.tpl", {
    db_name                  = var.db_name
    db_user                  = var.db_user
    db_password              = var.db_password
    semaphore_admin_user     = var.semaphore_admin_user
    semaphore_admin_password = var.semaphore_admin_password
    semaphore_admin_email    = var.semaphore_admin_email
  })

  tags = {
    Name = var.instance_name
  }
}
