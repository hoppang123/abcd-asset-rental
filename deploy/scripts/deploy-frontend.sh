#!/usr/bin/env bash
set -e

cd /home/ubuntu
if [ ! -d app-source ]; then
  git clone YOUR_GITHUB_REPOSITORY_URL app-source
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
nvm use 20

cd /home/ubuntu/app-source/frontend
npm install
npm run build

sudo rm -rf /var/www/asset-frontend/*
sudo mkdir -p /var/www/asset-frontend
sudo cp -r dist/* /var/www/asset-frontend/

sudo cp /home/ubuntu/app-source/deploy/nginx/abcd.com.conf /etc/nginx/sites-available/abcd.com.conf
sudo ln -sf /etc/nginx/sites-available/abcd.com.conf /etc/nginx/sites-enabled/abcd.com.conf
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl restart nginx

sudo systemctl status nginx --no-pager
