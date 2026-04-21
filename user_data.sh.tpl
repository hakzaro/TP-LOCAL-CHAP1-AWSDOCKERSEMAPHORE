#!/bin/bash
set -e
exec > /var/log/user-data.log 2>&1

echo "=== [1/5] Mise à jour système ==="
yum update -y

echo "=== [2/5] Installation de Docker ==="
amazon-linux-extras install -y docker
systemctl start docker
systemctl enable docker
usermod -aG docker ec2-user

echo "=== [3/5] Création du réseau Docker ==="
docker network create semaphore-net

echo "=== [4/5] Lancement du container PostgreSQL ==="
docker run -d \
  --name postgres \
  --restart unless-stopped \
  --network semaphore-net \
  -e POSTGRES_DB=${db_name} \
  -e POSTGRES_USER=${db_user} \
  -e POSTGRES_PASSWORD=${db_password} \
  -v pgdata:/var/lib/postgresql/data \
  postgres:15-alpine

echo "Attente que PostgreSQL soit prêt..."
sleep 20

echo "=== [5/5] Lancement du container Semaphore UI ==="
docker run -d \
  --name semaphore \
  --restart unless-stopped \
  --network semaphore-net \
  -p 80:3000 \
  -e SEMAPHORE_DB_DIALECT=postgres \
  -e SEMAPHORE_DB_HOST=postgres \
  -e SEMAPHORE_DB_PORT=5432 \
  -e SEMAPHORE_DB_NAME=${db_name} \
  -e SEMAPHORE_DB_USER=${db_user} \
  -e SEMAPHORE_DB=${db_name} \
  -e SEMAPHORE_DB_PASS=${db_password} \
  -e SEMAPHORE_ADMIN=${semaphore_admin_user} \
  -e SEMAPHORE_ADMIN_NAME=${semaphore_admin_user} \
  -e SEMAPHORE_ADMIN_EMAIL=${semaphore_admin_email} \
  -e SEMAPHORE_ADMIN_PASSWORD=${semaphore_admin_password} \
  semaphoreui/semaphore:latest

echo "=== Déploiement terminé ==="
