#!/usr/bin/env bash
set -e

cd /home/ubuntu
if [ ! -d app-source ]; then
  git clone YOUR_GITHUB_REPOSITORY_URL app-source
fi

cd app-source/backend
mvn clean package -DskipTests

sudo mkdir -p /home/ubuntu/apps/asset-backend
sudo cp -r . /home/ubuntu/apps/asset-backend/

sudo cp /home/ubuntu/app-source/deploy/systemd/asset-backend.service /etc/systemd/system/asset-backend.service
sudo systemctl daemon-reload
sudo systemctl enable asset-backend
sudo systemctl restart asset-backend

sudo systemctl status asset-backend --no-pager
