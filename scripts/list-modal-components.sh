#!/bin/bash
# Script para listar todos os componentes de Modal no projeto

FRONTEND_PATH="../FrontEnd"

echo "📦 LISTANDO COMPONENTES DE MODAL"
echo "=================================="
echo ""

# Verificar se pasta FrontEnd existe
if [ ! -d "$FRONTEND_PATH" ]; then
    echo "❌ Pasta $FRONTEND_PATH não encontrada!"
    echo "Execute este script da pasta deupetch-frontend-docs"
    exit 1
fi

cd "$FRONTEND_PATH"

echo "🔍 Buscando arquivos com 'Modal' no nome..."
echo ""

# Buscar em components/
echo "=== MODAIS EM src/components/ ==="
find src/components -name "*Modal*" -type f 2>/dev/null | while read -r file; do
    echo "  📄 $file"
done
echo ""

# Buscar em ds-deupetch/
echo "=== MODAIS EM src/ds-deupetch/ ==="
find src/ds-deupetch -name "*Modal*" -type f 2>/dev/null | while read -r file; do
    echo "  📄 $file"
done
echo ""

# Buscar por Dialog
echo "=== DIALOG COMPONENTS ==="
find src/components -name "*Dialog*" -type f 2>/dev/null | while read -r file; do
    echo "  📄 $file"
done
echo ""

# Contar total
TOTAL_MODALS=$(find src/components src/ds-deupetch -name "*Modal*" -o -name "*Dialog*" 2>/dev/null | wc -l)
echo "📊 Total de arquivos Modal/Dialog encontrados: $TOTAL_MODALS"
echo ""

# Buscar em pages por modais inline
echo "=== PÁGINAS COM MODAIS INLINE (verificar manualmente) ==="
grep -r "const.*Modal.*=.*(" src/pages --include="*.tsx" | head -20
echo ""

echo "✅ Listagem de componentes concluída!"
