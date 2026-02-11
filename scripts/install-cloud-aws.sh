#!/bin/bash
# ============================================================================
# DevBox - Instalação do AWS CLI v2
# ============================================================================
# Este script instala o AWS CLI v2 sob demanda
# Uso: ./install-cloud-aws.sh
# ============================================================================

set -e

echo "🔧 Instalando AWS CLI v2..."

# Cria diretório temporário
cd /tmp

# Baixa e instala
curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip -q awscliv2.zip
sudo ./aws/install

# Limpa
rm -rf aws awscliv2.zip

# Verifica instalação
echo ""
echo "✅ AWS CLI instalado com sucesso!"
aws --version

# Instruções
echo ""
echo "📝 Próximos passos:"
echo "   aws configure"
echo ""
echo "   Ou use credenciais de arquivo:"
echo "   mkdir -p ~/.aws"
echo "   echo '[default]' > ~/.aws/credentials"
echo "   echo 'aws_access_key_id = YOUR_KEY' >> ~/.aws/credentials"
echo "   echo 'aws_secret_access_key = YOUR_SECRET' >> ~/.aws/credentials"
