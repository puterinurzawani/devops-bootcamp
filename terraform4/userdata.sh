#!/bin/bash
set -euo pipefail

curl -fsSL https://get.docker.com | sh
systemctl enable --now docker

id ssm-user &>/dev/null || useradd -m ssm-user
usermod -aG docker ssm-user

mkdir -p /opt/rackula
cd /opt/rackula
curl -fsSL https://raw.githubusercontent.com/RackulaLives/Rackula/main/deploy/docker-compose.persist.yml -o docker-compose.yml
mkdir -p data && chown 1001:1001 data

docker compose up -d
