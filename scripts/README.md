# 🔍 Scripts de Análise - Tabs e Modais

Scripts para ajudar a mapear tabs e modais no projeto FrontEnd.

## 📋 Scripts Disponíveis

### 1. `find-tabs.sh` - Encontrar Tabs

Busca por todos os padrões de Tabs nas páginas:

- Tabs do Ant Design (`import { Tabs }`)
- Definições de items (Ant Design 5.x)
- TabPane (Ant Design 4.x)
- Componentes customizados

**Uso**:

```bash
cd scripts
./find-tabs.sh
```

---

### 2. `find-modals.sh` - Encontrar Modais

Busca por todos os padrões de Modais nas páginas:

- Modal do Ant Design
- Dialog components
- Props de modal (`open=`, `visible=`)
- Estados de modal (`useState`)
- Modais customizados

**Uso**:

```bash
cd scripts
./find-modals.sh
```

---

### 3. `list-modal-components.sh` - Listar Componentes de Modal

Lista todos os arquivos de componentes Modal no projeto:

- Modais em `src/components/`
- Modais em `src/ds-deupetch/`
- Dialog components
- Contagem total

**Uso**:

```bash
cd scripts
./list-modal-components.sh
```

---

### 4. `analyze-page.sh` - Analisar Página Específica

Analisa uma página específica em detalhes:

- Imports de Tabs
- Definições de tabs
- Imports de Modais
- Uso de modais
- Estados de modal
- Props de modal

**Uso**:

```bash
cd scripts
./analyze-page.sh src/pages/Customer/CustomerFormPage.tsx
```

**Exemplo completo**:

```bash
# Analisar página de cliente
./analyze-page.sh src/pages/Customer/CustomerFormPage.tsx

# Analisar PDV
./analyze-page.sh src/pages/Sales/Pdv.tsx

# Analisar agendamentos
./analyze-page.sh src/pages/Scheduling/SchedulingPage.tsx
```

---

## 📝 Fluxo de Trabalho Recomendado

### Passo 1: Visão Geral

Execute os scripts de visão geral:

```bash
cd scripts

# Ver todos os tabs
./find-tabs.sh > ../output/tabs-overview.txt

# Ver todos os modais
./find-modals.sh > ../output/modals-overview.txt

# Listar componentes
./list-modal-components.sh > ../output/modal-components.txt
```

### Passo 2: Análise por Página

Para cada rota do `06-mapa-rotas.md`, execute:

```bash
# Exemplo: Analisar CustomerFormPage
./analyze-page.sh src/pages/Customer/CustomerFormPage.tsx

# Anotar resultados no documento 13-mapeamento-tabs-modais.md
```

### Passo 3: Documentação

Atualize `docs/13-mapeamento-tabs-modais.md` com os resultados:

1. Número de tabs encontrados
2. Labels/nomes dos tabs
3. Modais utilizados
4. Onde cada modal é acionado
5. Tipo de cada modal (Form, Confirm, Detail, etc)

---

## 🎯 Páginas Prioritárias para Análise

Com base na complexidade, analise nesta ordem:

### Alta Prioridade (🔴 Complexas)

1. **CustomerFormPage** (`src/pages/Customer/CustomerFormPage.tsx`)

   - Já sabemos: 8 tabs
   - Foco: Mapear modais de cada tab

2. **Pdv** (`src/pages/Sales/Pdv.tsx`)

   - PDV com múltiplos modais esperados
   - Foco: Payment, Discount, Product Search

3. **Attendance** (`src/pages/Veterinary/Attendance.tsx`)

   - Prontuário veterinário
   - Foco: Prescription, Exams, Vaccines

4. **SchedulingPage** (`src/pages/Scheduling/SchedulingPage.tsx`)

   - Agendamentos DnD
   - Foco: Recurrence, Confirm, Cancel

5. **TypingNFeForm** (`src/pages/Invoices/TypingNFeForm.tsx`)
   - Wizard de NF-e
   - Foco: Steps e modals por step

### Média Prioridade

6. **InvoicesPage** (`src/pages/Invoices/InvoicesPage.tsx`)
7. **WhatsAppPage** (`src/pages/Chat/WhatsAppPage.tsx`)
8. **FinancialPage** (`src/pages/Financial/FinancialPage.tsx`)
9. **ReportsPage** (`src/pages/Reports/ReportsPage.tsx`)

### Baixa Prioridade

10. Demais páginas de listagem e formulários simples

---

## 💡 Dicas

### Para Tabs

Procure por:

```typescript
// Ant Design 5.x
const items = [
  { key: 'tab1', label: 'Tab 1', children: <Component1 /> },
  { key: 'tab2', label: 'Tab 2', children: <Component2 /> },
];

<Tabs items={items} />

// Ant Design 4.x
<Tabs>
  <TabPane tab="Tab 1" key="1">
    <Component1 />
  </TabPane>
</Tabs>
```

### Para Modais

Procure por:

```typescript
// Estado do modal
const [modalOpen, setModalOpen] = useState(false);
const [isModalVisible, setIsModalVisible] = useState(false);

// Uso do modal
<Modal open={modalOpen} onClose={() => setModalOpen(false)}>
  ...
</Modal>

// Modal customizado
<CustomerModal />
<ProductSearchModal />
<PaymentFormModal />
```

### Para Componentes de Modal

Procure arquivos:

```
src/components/Customer/CustomerModal.tsx
src/components/Modals/ConfirmModal.tsx
src/ds-deupetch/Modals/DPModal.tsx
```

---

## 📊 Template de Resultado

Use este formato para documentar cada página:

```markdown
### 🔷 `/customer/:id` - Formulário Cliente

**Arquivo**: `src/pages/Customer/CustomerFormPage.tsx`

**Análise executada em**: 2024-11-06

**Tabs**:

- ✅ Tab 1: Dados (key: 'dados')
- ✅ Tab 2: Pets (key: 'pets')
- ✅ Tab 3: Vendas (key: 'vendas')

**Modais** (total: 5):

#### Tab: Dados

- ✅ **AddressSearchModal** (SearchModal)
  - Acionado por: Botão "Buscar CEP"
  - Componente: `<AddressSearchModal open={...} />`
  - Arquivo: `src/components/Customer/AddressSearchModal.tsx`

#### Tab: Pets

- ✅ **PetFormModal** (FormModal)

  - Acionado por: Botão "Novo Pet"
  - Componente: `<PetFormModal open={...} />`
  - Arquivo: `src/components/Pet/PetFormModal.tsx`

- ✅ **PetDeleteConfirmModal** (ConfirmModal)
  - Acionado por: Botão "Excluir" na tabela
  - Componente: `<ConfirmModal open={...} />`
  - Arquivo: `src/ds-deupetch/Modals/ConfirmModal.tsx`

**Observações**:

- A página usa TabsAntDesign 5.x
- Modais são lazy-loaded
- 3 modais reutilizáveis do DS
```

---

## 🚀 Automação Futura

Para automatizar ainda mais, você pode:

### 1. Exportar para JSON

```bash
./find-tabs.sh | jq -R -s -c 'split("\n")' > tabs.json
```

### 2. Criar Script Python

```python
# analyze_all_pages.py
import os
import subprocess
import json

pages = [
    "src/pages/Customer/CustomerFormPage.tsx",
    "src/pages/Sales/Pdv.tsx",
    # ... outras páginas
]

results = {}
for page in pages:
    result = subprocess.run(
        ["./analyze-page.sh", page],
        capture_output=True,
        text=True
    )
    results[page] = result.stdout

# Salvar em JSON
with open("analysis-results.json", "w") as f:
    json.dump(results, f, indent=2)
```

### 3. Gerar Markdown Automaticamente

Criar script que lê JSON e gera markdown para o documento 13.

---

## 📞 Suporte

Se encontrar problemas:

1. Verifique se está executando da pasta `scripts/`
2. Verifique se a pasta `FrontEnd/` existe como irmã
3. Verifique permissões de execução: `chmod +x *.sh`
4. Verifique se o grep está instalado: `which grep`

---

## 📝 Checklist de Uso

- [ ] Executei `find-tabs.sh` e revisei resultados
- [ ] Executei `find-modals.sh` e revisei resultados
- [ ] Executei `list-modal-components.sh` e listei todos os modais
- [ ] Analisei cada página prioritária com `analyze-page.sh`
- [ ] Documentei resultados em `13-mapeamento-tabs-modais.md`
- [ ] Atualizei estatísticas no topo do documento 13
- [ ] Cruzei informações com `06-mapa-rotas.md`

---

**Última atualização**: 2024-11-06
