#!/bin/bash
# ============================================================================
# DevBox - Instalação do Google Cloud SDK
# ============================================================================
# Este script instala o gcloud CLI sob demanda
# Uso: ./install-cloud-gcp.sh
# ============================================================================

set -e

echo "🔧 Instalando Google Cloud SDK..."

# Adiciona repositório
echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" | \
    sudo tee /etc/apt/sources.list.d/google-cloud-sdk.list

# Adiciona chave
curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg | \
    sudo gpg --dearmor -o /usr/share/keyrings/cloud.google.gpg

# Instala
sudo apt-get update
sudo apt-get install -y google-cloud-cli

echo ""
echo "✅ Google Cloud SDK instalado com sucesso!"
gcloud version

# Instruções
echo ""
echo "📝 Próximos passos:"
echo "   gcloud init"
echo "   gcloud auth login"
echo ""
echo "   Ou use service account:"
echo "   gcloud auth activate-service-account --key-file=KEY_FILE.json"
