variable "instance_type" {
  description = "Type de l'instance EC2"
  type        = string
  default     = "t3.small"
}

variable "instance_name" {
  description = "Nom de l'instance EC2"
  type        = string
  default     = "semaphore-server"
}

variable "sg_port" {
  description = "Port HTTP exposé par Semaphore (mappé sur 3000 interne)"
  type        = number
  default     = 80
}

variable "key_name" {
  description = "Nom de la paire de clés SSH AWS"
  type        = string
  default     = "semaphore-key1234"
}

# ─── Paramètres PostgreSQL ─────────────────────────────────
variable "db_name" {
  description = "Nom de la base de données"
  type        = string
  default     = "semaphore"
}

variable "db_user" {
  description = "Utilisateur PostgreSQL"
  type        = string
  default     = "semaphore"
}

variable "db_password" {
  description = "Mot de passe PostgreSQL"
  type        = string
  default     = "SuperSecretDbPwd2026"
  sensitive   = true
}

# ─── Paramètres admin Semaphore ────────────────────────────
variable "semaphore_admin_user" {
  description = "Utilisateur admin Semaphore"
  type        = string
  default     = "admin"
}

variable "semaphore_admin_password" {
  description = "Mot de passe admin Semaphore UI"
  type        = string
  default     = "ChangeMe123!"
  sensitive   = true
}

variable "semaphore_admin_email" {
  description = "Email admin Semaphore"
  type        = string
  default     = "admin@localhost"
}
