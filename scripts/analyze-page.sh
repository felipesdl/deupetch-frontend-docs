#!/bin/bash
# Script para analisar uma página específica e encontrar tabs e modais

FRONTEND_PATH="../FrontEnd"

if [ -z "$1" ]; then
    echo "❌ Uso: ./analyze-page.sh <caminho-da-página>"
    echo "Exemplo: ./analyze-page.sh src/pages/Customer/CustomerFormPage.tsx"
    exit 1
fi

PAGE_PATH="$1"

echo "🔍 ANALISANDO PÁGINA: $PAGE_PATH"
echo "=================================================="
echo ""

# Verificar se pasta FrontEnd existe
if [ ! -d "$FRONTEND_PATH" ]; then
    echo "❌ Pasta $FRONTEND_PATH não encontrada!"
    exit 1
fi

cd "$FRONTEND_PATH"

# Verificar se arquivo existe
if [ ! -f "$PAGE_PATH" ]; then
    echo "❌ Arquivo não encontrado: $PAGE_PATH"
    exit 1
fi

echo "📄 Arquivo: $PAGE_PATH"
echo ""

# Buscar imports relacionados a Tabs
echo "=== IMPORTS DE TABS ==="
grep -n "import.*Tabs\|import.*TabPane" "$PAGE_PATH"
echo ""

# Buscar definições de tabs
echo "=== DEFINIÇÕES DE TABS ==="
grep -n "items.*=.*\[\|TabPane\|Tab\.Pane" "$PAGE_PATH" -A 10
echo ""

# Buscar imports relacionados a Modais
echo "=== IMPORTS DE MODAIS ==="
grep -n "import.*Modal\|import.*Dialog" "$PAGE_PATH"
echo ""

# Buscar uso de modais
echo "=== USO DE MODAIS ==="
grep -n "<Modal\|<Dialog\|Modal>\|Dialog>" "$PAGE_PATH"
echo ""

# Buscar estados de modal
echo "=== ESTADOS DE MODAL ==="
grep -n "useState.*modal\|useState.*Modal\|useState.*open\|useState.*visible" "$PAGE_PATH"
echo ""

# Buscar props de modal
echo "=== PROPS DE MODAL ==="
grep -n "open={.*}\|visible={.*}\|onClose\|onCancel\|onOk" "$PAGE_PATH"
echo ""

echo "✅ Análise concluída!"
echo ""
echo "💡 Próximos passos:"
echo "  1. Revise as seções acima"
echo "  2. Identifique quantos tabs existem"
echo "  3. Liste todos os modais usados"
echo "  4. Atualize o documento 13-mapeamento-tabs-modais.md"
