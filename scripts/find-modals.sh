#!/bin/bash
# Script para encontrar todos os Modais nas páginas do projeto FrontEnd

FRONTEND_PATH="../FrontEnd"

echo "🔍 ANALISANDO MODAIS NO PROJETO FRONTEND"
echo "=========================================="
echo ""

# Verificar se pasta FrontEnd existe
if [ ! -d "$FRONTEND_PATH" ]; then
    echo "❌ Pasta $FRONTEND_PATH não encontrada!"
    echo "Execute este script da pasta deupetch-frontend-docs"
    exit 1
fi

cd "$FRONTEND_PATH"

echo "📊 Buscando padrões de Modais..."
echo ""

# Buscar por Modal do Ant Design
echo "=== MODAIS DO ANT DESIGN (import { Modal }) ==="
grep -r "import.*Modal" src/pages --include="*.tsx" --include="*.ts" | head -30
echo ""

# Buscar por uso de Modal
echo "=== USO DE MODAL (<Modal />) ==="
grep -r "<Modal" src/pages --include="*.tsx" | head -30
echo ""

# Buscar por Dialog
echo "=== DIALOG COMPONENTS ==="
grep -r "Dialog\|<Dialog" src/pages --include="*.tsx" | head -20
echo ""

# Buscar por props de modal
echo "=== PROPS DE MODAL (open=, visible=) ==="
grep -r "open={.*}\|visible={.*}" src/pages --include="*.tsx" | head -30
echo ""

# Buscar por componentes customizados de Modal
echo "=== MODAIS CUSTOMIZADOS ==="
grep -r "DPModal\|FormModal\|ConfirmModal\|DetailModal" src/pages --include="*.tsx" | head -30
echo ""

# Buscar por estados de modal
echo "=== ESTADOS DE MODAL (useState) ==="
grep -r "useState.*modal\|useState.*Modal\|useState.*open" src/pages --include="*.tsx" | head -30
echo ""

echo "✅ Análise de Modais concluída!"
echo ""
echo "💡 Dica: Revise cada arquivo listado para identificar os modais"
