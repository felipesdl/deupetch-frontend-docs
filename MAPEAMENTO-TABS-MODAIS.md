# 📋 Resumo: Estrutura para Mapeamento de Tabs e Modais

## ✅ O Que Foi Criado

Criei uma estrutura completa para você mapear todos os **tabs** e **modais** do projeto FrontEnd:

### 1. 📄 Documento Principal

**Arquivo**: `docs/13-mapeamento-tabs-modais.md`

Este documento contém:

- Templates prontos para cada rota do sistema (50+ rotas)
- Seções organizadas por Layer (0, 1, 2, 3)
- Checkboxes para marcar progresso
- Espaço para documentar tabs e modais de cada página
- Guia de como rastrear tabs e modais no código
- Template de mapeamento padronizado

### 2. 🔧 Scripts de Automação

**Pasta**: `scripts/`

4 scripts bash criados:

#### `find-tabs.sh`

- Busca todas as implementações de Tabs nas páginas
- Procura padrões: Ant Design 5.x, 4.x, componentes customizados

#### `find-modals.sh`

- Busca todas as implementações de Modais nas páginas
- Procura: Modal, Dialog, estados, props

#### `list-modal-components.sh`

- Lista todos os arquivos de componentes Modal no projeto
- Busca em `src/components/` e `src/ds-deupetch/`

#### `analyze-page.sh <caminho>`

- Analisa uma página específica em detalhes
- Mostra imports, definições, usos de tabs e modais

### 3. 📖 Documentação

**Arquivo**: `scripts/README.md`

Guia completo de como usar os scripts:

- Exemplos de uso
- Fluxo de trabalho recomendado
- Páginas prioritárias
- Templates de resultado
- Dicas de automação futura

---

## 🚀 Como Usar (Passo a Passo)

### Passo 1: Executar Scripts de Visão Geral

```bash
cd scripts

# Encontrar todos os tabs
./find-tabs.sh

# Encontrar todos os modais
./find-modals.sh

# Listar componentes Modal
./list-modal-components.sh
```

### Passo 2: Analisar Páginas Prioritárias

Páginas mais complexas primeiro:

```bash
# 1. CustomerFormPage (já sabemos que tem 8 tabs)
./analyze-page.sh src/pages/Customer/CustomerFormPage.tsx

# 2. PDV (esperamos muitos modais)
./analyze-page.sh src/pages/Sales/Pdv.tsx

# 3. Atendimento Veterinário
./analyze-page.sh src/pages/Veterinary/Attendance.tsx

# 4. Agendamentos
./analyze-page.sh src/pages/Scheduling/SchedulingPage.tsx

# 5. Emissão NF-e
./analyze-page.sh src/pages/Invoices/TypingNFeForm.tsx
```

### Passo 3: Documentar Resultados

Para cada página analisada, abra `docs/13-mapeamento-tabs-modais.md` e:

1. Encontre a seção da rota
2. Preencha os checkboxes de tabs encontrados
3. Liste todos os modais
4. Para cada modal, documente:
   - Nome do componente
   - Tipo (FormModal, ConfirmModal, etc)
   - Quando é acionado (botão, ação, etc)
   - Localização do arquivo

**Exemplo de preenchimento**:

````markdown
### 👥 `/customer/:id` - Formulário Cliente ⭐ COMPLEXO

**Arquivo**: `src/pages/Customer/CustomerFormPage.tsx`

**Tabs**: ✅ **8 TABS IDENTIFICADOS**

1. ✅ **Dados** - Informações básicas do cliente
2. ✅ **Pets** - Lista de pets do cliente
3. ✅ **Vendas** - Histórico de vendas
4. ✅ **Agendamentos** - Histórico de agendamentos
5. ✅ **Crédito** - Gestão de crédito
6. ✅ **Cashback** - Pontos e resgates
7. ✅ **Documentos** - Anexos e documentos
8. ✅ **Outros** - Informações adicionais

**Modais por Tab**:

#### Tab 2: Pets

- ✅ **PetFormModal** (FormModal)

  - Acionado por: Botão "Novo Pet" na toolbar
  - Componente: `<PetFormModal open={isPetModalOpen} onClose={closePetModal} />`
  - Localização: `src/components/Pet/PetFormModal.tsx`

- ✅ **PetDeleteModal** (ConfirmModal)

  - Acionado por: Botão "Excluir" na lista de pets
  - Componente: `<ConfirmModal open={...} title="Excluir Pet?" />`
  - Localização: `src/ds-deupetch/Modals/ConfirmModal.tsx`

- ✅ **VaccineHistoryModal** (DetailModal)
  - Acionado por: Link "Ver vacinas" na card do pet
  - Componente: `<VaccineHistoryModal petId={selectedPet.id} />`
  - Localização: `src/components/Pet/VaccineHistoryModal.tsx`

```

```
````

---

## 📊 Estrutura do Documento 13

O documento está organizado assim:

```
13-mapeamento-tabs-modais.md
│
├── 📊 Estatísticas (atualizar conforme progresso)
├── 🔍 Como Rastrear (guia técnico)
│
├── 📋 LAYER 0: Rotas Públicas
│   ├── /signin
│   ├── /signup
│   └── ...
│
├── 📋 LAYER 1: Rotas Principais
│   ├── /home
│   ├── /dashboard
│   ├── /customer
│   ├── /sales
│   ├── /scheduling
│   ├── /veterinary
│   ├── /invoices
│   ├── /financial
│   ├── /reports
│   ├── /chat
│   └── ...
│
├── 📋 LAYER 2: Rotas com ID
│   ├── /customer/:id ⭐ (8 tabs conhecidos)
│   ├── /customer/pets/:id
│   ├── /sales/pdv/:id
│   ├── /orders/edit/:id
│   ├── /cash-register/:id
│   ├── /veterinary/attendance/:id
│   ├── /invoices-edit
│   └── ...
│
├── 🎨 Componentes de Modal Identificados
│   ├── Modais Globais
│   ├── Modais de Domínio (Customer, Pet, Sale, etc)
│   └── ...
│
├── 🔍 Scripts de Análise
│   ├── Script 1: find-tabs.sh
│   ├── Script 2: find-modals.sh
│   ├── Script 3: list-modal-components.sh
│   └── Script 4: analyze-page.sh
│
├── 📝 Template de Mapeamento (copiar e colar)
└── 🎯 Próximos Passos
```

---

## 🎯 Páginas Prioritárias (Ordem Recomendada)

### 🔴 Alta Complexidade (fazer primeiro)

1. **CustomerFormPage** - 8 tabs, múltiplos modais esperados
2. **Pdv** - PDV com payment, discount, product search
3. **Attendance** - Prontuário veterinário completo
4. **SchedulingPage** - Agendamentos com DnD
5. **TypingNFeForm** - Wizard de NF-e com 5 steps

### 🟠 Média Complexidade

6. **InvoicesPage** - Tabs por tipo de nota
7. **WhatsAppPage** - Chat + templates + gatilhos
8. **FinancialPage** - Contas a pagar/receber
9. **ReportsPage** - Tabs por tipo de relatório
10. **InformationCashRegister** - Movimentos do caixa

### 🟢 Baixa Complexidade

11. Demais páginas de listagem e formulários simples

---

## 📈 Progresso Esperado

Com os scripts, você conseguirá:

1. **Visão geral** em ~30 minutos

   - Executar 3 scripts
   - Ver panorama geral do projeto

2. **Análise detalhada** por página em ~15-30 min cada

   - Executar `analyze-page.sh`
   - Documentar resultados
   - Preencher checkboxes

3. **Mapeamento completo** estimado:
   - 5 páginas complexas: ~2-3 horas
   - 5 páginas médias: ~1-2 horas
   - 10 páginas simples: ~1-2 horas
   - **Total**: 4-7 horas de trabalho

---

## 💡 Dicas Importantes

### Ao Executar Scripts

- Execute sempre da pasta `scripts/`
- Verifique se pasta `FrontEnd/` existe como irmã deste projeto
- Scripts já têm permissão de execução (`chmod +x`)

### Ao Analisar Código

Procure por estes padrões:

```typescript
// TABS - Ant Design 5.x
const items = [
  { key: 'tab1', label: 'Tab 1', children: <Content1 /> },
  { key: 'tab2', label: 'Tab 2', children: <Content2 /> },
];
<Tabs items={items} />

// TABS - Ant Design 4.x
<Tabs>
  <TabPane tab="Tab 1" key="1"><Content1 /></TabPane>
</Tabs>

// MODAIS - Estado
const [open, setOpen] = useState(false);
const [visible, setVisible] = useState(false);

// MODAIS - Uso
<Modal open={open} onClose={() => setOpen(false)}>...</Modal>
<CustomerModal open={modalOpen} />
```

### Ao Documentar

- Marque checkboxes conforme completa
- Use emojis para destacar (✅, ⚠️, 🔴)
- Seja específico nos nomes dos modais
- Indique o arquivo fonte de cada modal
- Anote observações relevantes

---

## 🔄 Integração com Documentação Existente

Após mapear tabs e modais:

1. **Atualizar** `06-mapa-rotas.md` com informações de tabs/modais
2. **Criar** seção expandida em cada rota com árvore completa:

   ```
   Rota → Tabs → Modais
   ```

3. **Adicionar** estatísticas ao topo do documento:
   - Total de tabs por página
   - Total de modais por categoria
   - Modais mais reutilizados

---

## 📞 Próximos Passos Imediatos

### Hoje (30 min)

1. ✅ Revisar estrutura criada
2. ✅ Executar script `find-tabs.sh`
3. ✅ Executar script `find-modals.sh`
4. ✅ Executar script `list-modal-components.sh`
5. ✅ Ter visão geral do projeto

### Amanhã (2-3 horas)

6. Analisar CustomerFormPage
7. Analisar Pdv
8. Analisar Attendance
9. Documentar resultados

### Esta Semana

10. Completar 10 páginas principais
11. Atualizar estatísticas
12. Integrar com mapa de rotas

---

## ✅ Checklist de Validação

Antes de começar:

- [ ] Pasta `FrontEnd/` existe como irmã?
- [ ] Scripts têm permissão de execução?
- [ ] Consigo executar `./find-tabs.sh` sem erro?

Durante o trabalho:

- [ ] Executei visão geral com 3 scripts?
- [ ] Estou preenchendo checkboxes no documento 13?
- [ ] Estou documentando localização dos arquivos?
- [ ] Estou anotando como modais são acionados?

Ao finalizar cada página:

- [ ] Todos os tabs estão listados?
- [ ] Todos os modais estão documentados?
- [ ] Tipos de modais estão corretos?
- [ ] Localizações dos arquivos estão corretas?

---

## 🎉 Resultado Final

Ao concluir o mapeamento, você terá:

✅ **Documento completo** com todos tabs e modais do sistema  
✅ **Árvore navegacional** completa: Rota → Tab → Modal  
✅ **Inventário de modais** reutilizáveis  
✅ **Estatísticas precisas** de componentes  
✅ **Base para refatoração** e consolidação de modais duplicados  
✅ **Documentação atualizada** para novos desenvolvedores

---

**Boa análise! 🚀**

---

**Criado em**: 2024-11-06  
**Por**: GitHub Copilot  
**Contexto**: Projeto DeuPetch - Análise Técnica FrontEnd
