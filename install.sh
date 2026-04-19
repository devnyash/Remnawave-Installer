#!/bin/bash

set -e

echo "== Установка Docker =="
sudo curl -fsSL https://get.docker.com | sh

echo "== Создание директории =="
sudo mkdir -p /opt/remnanode
sudo chown $USER:$USER /opt/remnanode
cd /opt/remnanode

echo "== Вставь docker-compose конфиг =="
echo "Когда закончишь — нажми CTRL+D"
echo "------------------------------------"

cat > docker-compose.yml

echo "------------------------------------"
echo "Конфиг сохранён в /opt/remnanode/docker-compose.yml"

echo "== Запуск контейнеров =="
docker compose up -d

echo "== Логи (Ctrl+C для выхода) =="
docker compose logs -f -t