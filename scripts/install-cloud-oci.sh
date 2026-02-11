#!/bin/bash
# ============================================================================
# DevBox - Instalação do Oracle Cloud (OCI) CLI
# ============================================================================
# Este script instala o OCI CLI sob demanda
# Uso: ./install-cloud-oci.sh
# ============================================================================

set -e

echo "🔧 Instalando Oracle Cloud (OCI) CLI..."

# Instala via pip
pip3 install --user oci-cli

# Adiciona ao PATH se necessário
export PATH="$HOME/.local/bin:$PATH"

echo ""
echo "✅ OCI CLI instalado com sucesso!"
oci --version

# Instruções
echo ""
echo "📝 Próximos passos:"
echo "   oci setup config"
echo ""
echo "   Isso criará ~/.oci/config com suas credenciais."
echo ""
echo "   Ou use bootstrapping:"
echo "   oci setup bootstrap --region us-ashburn-1"
