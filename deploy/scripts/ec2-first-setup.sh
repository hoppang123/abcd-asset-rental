#!/usr/bin/env bash
set -e

sudo apt update
sudo apt install -y openjdk-17-jdk git nginx mysql-client unzip curl maven

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
nvm install 20
nvm use 20

mkdir -p ~/apps
mkdir -p /var/www/asset-frontend

echo "초기 설치 완료"
java -version
node -v
npm -v
nginx -v
