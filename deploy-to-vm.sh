#!/bin/bash
set -e

# === CONFIGURATION ===

# === CONFIGURATION ===
VM_USER="your-username"
VM_INSTANCE="your-instance-name"
VM_ZONE="us-central1-a"
VM_PROJECT="your-gcp-project"
VM_APP_DIR="/home/your-username/todo-app"
PM2_APP_NAME="todo-app"


# === BUILD & PREPARE ARTIFACTS LOCALLY ===
echo "Building app and preparing production artifacts..."

# Instala dependências de produção e faz build local
/home/your-username/.nvm/versions/node/v20.19.4/bin/npm ci
/home/your-username/.nvm/versions/node/v20.19.4/bin/npm run build

# Cria diretório temporário para o pacote de deploy
DEPLOY_TMP_DIR="/tmp/todo-app-deploy-$$"
mkdir -p "$DEPLOY_TMP_DIR"
cp -r .next public package.json node_modules "$DEPLOY_TMP_DIR/"

# Compacta os arquivos necessários em um tarball temporário
tar czf /tmp/app-deploy.tgz -C "$DEPLOY_TMP_DIR" .

# Limpa diretório temporário
rm -rf "$DEPLOY_TMP_DIR"

# === FILE SYNC ===
echo "Enviando arquivos de produção para a VM via gcloud compute scp..."
gcloud compute scp --zone="$VM_ZONE" --project="$VM_PROJECT" /tmp/app-deploy.tgz "$VM_USER@$VM_INSTANCE:/tmp/app-deploy.tgz"

# Extrai e sincroniza na VM
gcloud compute ssh "$VM_USER@$VM_INSTANCE" --zone="$VM_ZONE" --project="$VM_PROJECT" --command="\
  set -e; \
  mkdir -p '$VM_APP_DIR'; \
  tar xzf /tmp/app-deploy.tgz -C '$VM_APP_DIR'; \
  rm /tmp/app-deploy.tgz; \
  echo 'Files extracted.' \
"

# Remove o tarball local
rm /tmp/app-deploy.tgz



# === REMOTE COMMANDS ===

gcloud compute ssh "$VM_USER@$VM_INSTANCE" --zone="$VM_ZONE" --project="$VM_PROJECT" --command="\
  set -e; \
  export PATH=/home/your-username/.nvm/versions/node/v20.19.4/bin:\$PATH; \
  cd '$VM_APP_DIR'; \
  pm2 reload '$PM2_APP_NAME' --update-env; \
  sleep 5; \
  curl --fail http://localhost:3000/api/health \
"

echo "Deployment complete!"
