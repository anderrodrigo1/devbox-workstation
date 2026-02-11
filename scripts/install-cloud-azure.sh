#!/bin/bash
# ============================================================================
# DevBox - Instalação do Azure CLI
# ============================================================================
# Este script instala o Azure CLI sob demanda
# Uso: ./install-cloud-azure.sh
# ============================================================================

set -e

echo "🔧 Instalando Azure CLI..."

# Instala dependências
sudo apt-get update
sudo apt-get install -y ca-certificates curl apt-transport-https lsb-release gnupg

# Adiciona chave Microsoft
curl -sL https://packages.microsoft.com/keys/microsoft.asc | \
    gpg --dearmor | \
    sudo tee /etc/apt/keyrings/microsoft.gpg > /dev/null

# Adiciona repositório
AZ_REPO=$(lsb_release -cs)
echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/microsoft.gpg] https://packages.microsoft.com/repos/azure-cli/ $AZ_REPO main" | \
    sudo tee /etc/apt/sources.list.d/azure-cli.list

# Instala
sudo apt-get update
sudo apt-get install -y azure-cli

echo ""
echo "✅ Azure CLI instalado com sucesso!"
az version

# Instruções
echo ""
echo "📝 Próximos passos:"
echo "   az login"
echo ""
echo "   Ou use service principal:"
echo "   az login --service-principal -u APP_ID -p PASSWORD --tenant TENANT"
