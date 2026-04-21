# TP Semaphore UI + PostgreSQL sur AWS — Terraform

## Architecture
- 1 instance EC2 (Amazon Linux 2, t3.small)
- Docker installé au boot via user_data
- 2 containers sur un réseau Docker dédié `semaphore-net` :
  - `postgres` (PostgreSQL 15-alpine) avec volume persistant `pgdata`
  - `semaphore` (semaphoreui/semaphore:latest) exposé sur port 80

## Utilisation

```bash
terraform init
terraform plan
terraform apply
```

Attendre 3-4 min après le apply (installation Docker + pull des 2 images + init Postgres).

## Accès
- URL : voir output `semaphore_url`
- Login : `admin`
- Password : `ChangeMe123!` (variable `semaphore_admin_password`)

## SSH et debug
```bash
chmod 600 semaphore-key.pem
ssh -i semaphore-key.pem ec2-user@<IP>

# Voir les containers
sudo docker ps

# Logs Semaphore
sudo docker logs -f semaphore

# Logs PostgreSQL
sudo docker logs postgres

# Logs du user_data (si l'init échoue)
sudo cat /var/log/user-data.log
```

## Nettoyage
```bash
terraform destroy
```
