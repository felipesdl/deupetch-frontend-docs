#!/bin/bash
# Script exemplo de análise completa de uma página

PAGE_PATH="$1"
OUTPUT_FILE="analysis-$(basename ${PAGE_PATH%.tsx}).md"

if [ -z "$PAGE_PATH" ]; then
    echo "❌ Uso: ./analyze-with-output.sh <caminho-da-página>"
    echo "Exemplo: ./analyze-with-output.sh src/pages/Customer/CustomerFormPage.tsx"
    exit 1
fi

FRONTEND_PATH="../FrontEnd"

if [ ! -d "$FRONTEND_PATH" ]; then
    echo "❌ Pasta $FRONTEND_PATH não encontrada!"
    exit 1
fi

cd "$FRONTEND_PATH"

if [ ! -f "$PAGE_PATH" ]; then
    echo "❌ Arquivo não encontrado: $PAGE_PATH"
    exit 1
fi

echo "🔍 Analisando: $PAGE_PATH"
echo "📄 Salvando em: ../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo ""

# Criar pasta output se não existir
mkdir -p ../deupetch-frontend-docs/output

# Iniciar arquivo de saída
cat > "../deupetch-frontend-docs/output/$OUTPUT_FILE" << EOF
# Análise: $(basename ${PAGE_PATH%.tsx})

**Arquivo**: \`$PAGE_PATH\`  
**Data**: $(date +"%Y-%m-%d %H:%M")

---

## 📋 Tabs Encontrados

EOF

# Buscar tabs
echo "### Imports de Tabs" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```typescript' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
grep -n "import.*Tabs\|import.*TabPane" "$PAGE_PATH" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE" 2>/dev/null || echo "Nenhum import encontrado" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo "" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"

echo "### Definições de Tabs" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```typescript' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
grep -n "items.*=.*\[\|TabPane\|Tab\.Pane" "$PAGE_PATH" -A 10 >> "../deupetch-frontend-docs/output/$OUTPUT_FILE" 2>/dev/null || echo "Nenhuma definição encontrada" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo "" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"

# Buscar modais
cat >> "../deupetch-frontend-docs/output/$OUTPUT_FILE" << EOF

---

## 🪟 Modais Encontrados

### Imports de Modais
\`\`\`typescript
EOF

grep -n "import.*Modal\|import.*Dialog" "$PAGE_PATH" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE" 2>/dev/null || echo "Nenhum import encontrado" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo "" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"

echo "### Estados de Modal" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```typescript' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
grep -n "useState.*modal\|useState.*Modal\|useState.*open\|useState.*visible" "$PAGE_PATH" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE" 2>/dev/null || echo "Nenhum estado encontrado" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo "" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"

echo "### Uso de Modais" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```typescript' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
grep -n "<Modal\|<Dialog\|Modal>\|Dialog>" "$PAGE_PATH" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE" 2>/dev/null || echo "Nenhum uso encontrado" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo '```' >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"
echo "" >> "../deupetch-frontend-docs/output/$OUTPUT_FILE"

# Adicionar template de documentação
cat >> "../deupetch-frontend-docs/output/$OUTPUT_FILE" << EOF

---

## 📝 Template para Documentação

Use este template no arquivo \`13-mapeamento-tabs-modais.md\`:

\`\`\`markdown
### 🔷 \`/rota-exemplo\` - $(basename ${PAGE_PATH%.tsx})

**Arquivo**: \`$PAGE_PATH\`

**Tabs**: 
- [ ] Tab 1: [Nome do Tab]
- [ ] Tab 2: [Nome do Tab]
- [ ] Tab 3: [Nome do Tab]

**Modais**:
- [ ] **[Nome do Modal]** (Tipo: FormModal/ConfirmModal/DetailModal)
  - Acionado por: [Botão/Ação]
  - Componente: \`<NomeDoModal />\`
  - Localização: \`src/components/.../NomeDoModal.tsx\`

**Observações**:
- [Adicionar observações relevantes]
\`\`\`

---

## ✅ Próximos Passos

1. [ ] Revisar imports encontrados
2. [ ] Identificar quantos tabs existem
3. [ ] Listar todos os modais
4. [ ] Documentar onde cada modal é acionado
5. [ ] Atualizar documento 13-mapeamento-tabs-modais.md
6. [ ] Marcar checkboxes como completo

EOF

echo "✅ Análise salva em: output/$OUTPUT_FILE"
echo ""
echo "📖 Abra o arquivo para ver resultados detalhados:"
echo "   cat output/$OUTPUT_FILE"
