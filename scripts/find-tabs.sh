#!/bin/bash
# Script para encontrar todos os Tabs nas páginas do projeto FrontEnd

FRONTEND_PATH="../FrontEnd"

echo "🔍 ANALISANDO TABS NO PROJETO FRONTEND"
echo "========================================"
echo ""

# Verificar se pasta FrontEnd existe
if [ ! -d "$FRONTEND_PATH" ]; then
    echo "❌ Pasta $FRONTEND_PATH não encontrada!"
    echo "Execute este script da pasta deupetch-frontend-docs"
    exit 1
fi

cd "$FRONTEND_PATH"

echo "📊 Buscando padrões de Tabs..."
echo ""

# Buscar por Tabs do Ant Design
echo "=== TABS DO ANT DESIGN (import { Tabs }) ==="
grep -r "import.*Tabs" src/pages --include="*.tsx" --include="*.ts" | head -20
echo ""

# Buscar por definições de items (padrão Ant Design 5.x)
echo "=== DEFINIÇÕES DE TABS (items = [ ... ]) ==="
grep -r "items.*=.*\[" src/pages --include="*.tsx" -A 5 | head -50
echo ""

# Buscar por TabPane (Ant Design 4.x)
echo "=== TAB PANE (Ant Design 4.x) ==="
grep -r "TabPane\|Tab.Pane" src/pages --include="*.tsx" | head -20
echo ""

# Buscar por componentes customizados de Tab
echo "=== COMPONENTES CUSTOMIZADOS DE TAB ==="
grep -r "DPTabs\|CustomTabs" src/pages --include="*.tsx" | head -20
echo ""

echo "✅ Análise de Tabs concluída!"
echo ""
echo "💡 Dica: Revise cada arquivo listado para identificar os tabs"
