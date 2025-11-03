---
id: 03-componentes-ui
slug: /componentes-ui
title: 3. Componentes e UI
---

# 🗂️ 3. Árvore Completa: Rotas → Tabs → Modais

[← Anterior: Arquitetura e Rotas](./02-arquitetura-rotas.md) | [→ Próximo: Problemas e Soluções](./04-problemas-solucoes.md)

---

## 📊 Estatísticas Gerais

| Métrica                | Quantidade |
| ---------------------- | ---------- |
| **Rotas Mapeadas**     | 6/50       |
| **Total de Tabs**      | 25         |
| **Total de Modais**    | 45+        |
| **Páginas com Tabs**   | 4          |
| **Páginas com Modais** | 6          |

---

## 🌳 Árvore de Navegação Completa

### Legenda

- 📁 **Rota** - Caminho da URL
- 📂 **Tab** - Aba dentro da página
- 🔲 **Modal** - Janela modal/diálogo
- 📄 **Arquivo** - Localização do componente

---

## 🎯 Páginas Mapeadas

### 1️⃣ Formulário de Cliente

```
📁 /customer/:id
   📄 src/pages/Customers/FormCustomer/index.tsx

   📂 Tab 1: Cadastro do Cliente (CUSTOMER_REGISTER)
      📄 FormCustomerSingle/index.tsx

   📂 Tab 2: Pets (CUSTOMER_PETS)
      📄 Pets/index.tsx
      🔲 FormPetModal - Cadastro/edição de pet
      🔲 DPDecisionModal - Confirmação de ações

   📂 Tab 3: Créditos (CUSTOMER_CREDITS)
      📄 Credits/index.tsx
      🔲 EditCreditModal - Edição de crédito
      🔲 DPDecisionModal - Confirmação de ações

   📂 Tab 4: Controle de Cashback (CUSTOMER_CASHBACK_CONTROL)
      📄 Cashback/index.tsx
      🔲 ModalCancelCashback - Cancelar cashback

   📂 Tab 5: Pacotes de Serviço (CUSTOMER_SERVICE_PACK)
      📄 ServicePackConsume/index.tsx
      📄 Sub: SchedulesServicePackConsume/index.tsx
      📄 Sub: DetailServicePackConsume/index.tsx
      🔲 ChangeValidityModal - Alterar validade

   📂 Tab 6: Serviços (CUSTOMER_SERVICES)
      📄 Services/index.tsx
      📄 Sub: DetailServicePackConsume/index.tsx

   📂 Tab 7: Histórico de Vendas (CUSTOMER_SALES_HISTORY)
      📄 SalesHistory/index.tsx
      📄 Sub: DetailSaleItem/index.tsx

   📂 Tab 8: Vendas Abertas (CUSTOMER_OPEN_SALES)
      📄 SalesOpened/index.tsx
      📄 Sub: DetailSaleItem/index.tsx

   📂 Tab 9: Financeiro Aberto (CUSTOMER_OPEN_FINANCIAL)
      📄 FinancialsOpened/index.tsx
      🔲 PartialMultiplesSettledToReceiveModal - Liquidação parcial/múltipla
```

---

### 2️⃣ PDV (Ponto de Venda)

```
📁 /sales/pdv
   📄 src/pages/Sales/pdv.tsx

   ❌ Sem tabs - Interface única

   🔲 AddSocialIdModal - Adicionar ID social (CPF/CNPJ)
      📄 modals/AddSocialIdModal.tsx

   🔲 AddSocialIdToSaleModal - Adicionar ID social à venda
      📄 modals/AddSocialIdToSaleModal.tsx

   🔲 AwaitingIssueNFCeModal - Aguardando emissão de NFC-e
      📄 modals/AwaitingIssueNFCeModal.tsx

   🔲 EditSaleItemModal - Editar item da venda
      📄 modals/EditSaleItemModal.tsx

   🔲 FinalizeSaleModal - Finalizar venda
      📄 modals/FinalizeSaleModal.tsx

   🔲 GenerateNfceModal - Gerar NFC-e
      📄 modals/GenerateNfceModal.tsx

   🔲 IssueNFSeInvoiceModal - Emitir NFS-e
      📄 modals/IssueNFSeInvoiceModal.tsx

   🔲 PaymentModal - Pagamento
      📄 modals/PaymentModal.tsx

   🔲 QueryAttendanceItemsModal - Consultar itens de atendimento
      📄 QueryAttendanceItemsModal.tsx

   🔲 QueryBookingsItemsModal - Consultar itens de agendamentos
      📄 QueryBookingsItemsModal.tsx

   🔲 QueryModalCustomers - Consultar clientes
      📄 src/pages/Customers/QueryCustomerModal.tsx

   🔲 QueryProductModal - Consultar produtos
      📄 src/pages/RecordsPage/Product/QueryProductModal.tsx

   🔲 DeleteModalDecision - Confirmação de exclusão
      📄 src/components/DeleteModalDecision.tsx

   🔲 DPDecisionModal - Modal de decisão
      📄 Design System DeuPetch
```

---

### 3️⃣ Atendimento Veterinário

```
📁 /veterinary/attendance/:id
   📄 src/pages/Veterinary/Attendance/index.tsx

   ❌ Sem tabs tradicionais - Sistema de Views/Seções

   📂 View 1: Dados Iniciais (INITIAL_DATA)
      📄 InitialData/index.tsx

   📂 View 2: Protocolo de Medicação (MEDICATION_PROTOCOL)
      📄 Medication/index.tsx

   📂 View 3: Solicitar Exames (REQUEST_EXAM)
      📄 RequestExam/index.tsx
      🔲 FormRequestExamModal

   📂 View 4: Receitas (RECIPE)
      📄 Recipe/index.tsx
      📄 Sub: DetailRecipe/index.tsx
      🔲 FormRecipeModal

   📂 View 5: Atestados (CERTIFICATE)
      📄 Certificate/index.tsx
      🔲 FormCertificateModal

   📂 View 6: Arquivos/Anexos (FILES)
      📄 AttendanceFiles/index.tsx

   📂 View 7: Diária (DAILY)
      📄 AttendanceDaily/index.tsx

   📂 View 8: Medicação/Itens (MEDICATION)
      📄 AttendanceItem/index.tsx

   📂 View 9: Finalização (FINALIZE)
      📄 Finalization/index.tsx

   🔲 QueryModalPets - Selecionar Pet
      📄 src/pages/Pet/QueryPetModal.tsx

   🔲 QueryDoctorModal - Selecionar Veterinário
      📄 src/pages/Veterinary/Doctors/QueryDoctorModal.tsx

   🔲 FormPetModal - Cadastrar/Editar Pet
      📄 src/pages/Pet/FormPetModal.tsx

   🔲 DPDecisionModal - Confirmações
      📄 Design System DeuPetch

   📄 Relatórios: AttendanceReport/
      📄 Sub: AttendanceItemsTable/index.tsx
      📄 Sub: AttendanceTable/index.tsx
   📄 AttendanceList/index.tsx - Lista de atendimentos
   📄 components/MoreDropDown/ - Dropdown de ações
   📄 components/TimerAttendance/ - Timer do atendimento
```

---

### 4️⃣ Agendamentos

```
📁 /scheduling
   📄 src/pages/SchedulingPage/index.tsx

   ❌ Sem tabs - Interface de calendário

   🔲 EditSchedulingModal - Criar/Editar Agendamento
      📄 EditSchedulingModal/index.tsx
      📄 Sub: components/ServiceBookingItem.tsx

   🔲 DetailSchedulingModal - Detalhes do Agendamento
      📄 DetailSchedulingModal/index.tsx

   🔲 SelectServiceToNewSaleModal - Selecionar Serviço para Nova Venda
      📄 SelectServiceToNewSaleModal/index.tsx

   🔲 SelectServiceToNewSaleMultipleBookingsModal - Selecionar Serviços (Múltiplos)
      📄 SelectServiceToNewSaleMultipleBookingsModal/index.tsx

   🔲 SearchScheduling - Buscar Agendamentos
      📄 SearchScheduling/index.tsx
```

---

### 5️⃣ Wizard de Nota Fiscal (NF-e)

```
📁 /invoices-edit
   📄 src/pages/InvoicesPage/TypingNFeForm/index.tsx

   📂 Tab 1: Dados do Destinatário (INVOICE_ISSUE_DATA)
      📄 src/components/Invoices/Issued/Form/FormStepInvoiceAddressee.tsx

   📂 Tab 2: Transportadora (INVOICE_ISSUE_CARRYING)
      📄 src/components/Invoices/Issued/Form/FormStepInvoiceCarrying.tsx

   📂 Tab 3: Itens/Produtos (INVOICE_ISSUE_ITEMS)
      📄 src/components/Invoices/Issued/Form/FormStepInvoiceItems.tsx

   📂 Tab 4: Financeiro/Pagamento (INVOICE_ISSUE_FINANCIAL)
      📄 src/components/Invoices/Issued/Form/FormStepInvoiceFinancials.tsx

   📂 Tab 5: Informações Adicionais (INVOICE_ISSUE_ADDITIONAL)
      📄 src/components/Invoices/Issued/Form/FormStepInvoiceAdditional.tsx

   🔲 ModalCancelInvoice - Cancelar NF-e
      📄 src/components/Invoices/Issued/ModalCancelInvoice.tsx

   🔲 QueryTaxationRulesModal - Consultar Regras de Tributação
      📄 src/components/PetShop/TaxationRules/QueryTaxationRulesModal.tsx

   🔲 QuerySalesModal - Consultar Vendas (para referenciar)
      📄 src/pages/Sales/QuerySalesModal.tsx

   🔲 QueryInvoicesImportsModal - Consultar Importações de NF
      📄 src/pages/InvoicesPage/QueryInvoicesImportsModal.tsx

   🔲 QueryInvoicesIssuedsModal - Consultar NF-e Emitidas
      📄 src/pages/InvoicesPage/QueryInvoicesIssuedsModal.tsx

   🔲 AwaitingIssueNFeModal - Aguardando Emissão de NF-e
      📄 AwaitingIssueNFeModal.tsx

   🔲 DPDecisionModal - Confirmações
      📄 Design System DeuPetch
```

---

### 6️⃣ Financeiro

```
📁 /financial
   📄 src/pages/Financial/index.tsx

   📂 Tab 1: Contas a Receber (FINANCIAL_BILL_TO_RECEIVE)
      📄 BillToReceive/index.tsx
      🔲 FormBillToReceiveModal - Criar/Editar conta a receber
      🔲 MultiplesSettledToReceiveModal - Liquidação múltipla
      🔲 PartialMultiplesSettledToReceiveModal - Liquidação parcial múltipla

   📂 Tab 2: Contas a Pagar (FINANCIAL_BILL_TO_PAY)
      📄 BillToPay/index.tsx
      🔲 FormBillToPayModal - Criar/Editar conta a pagar
      🔲 MultiplesSettledModal - Liquidação múltipla

   🔲 ModalDetailInstallment - Detalhes da parcela (Compartilhado)
      📄 ModalDetailInstallment/index.tsx
```

---

## 📝 Padrões Identificados

### 1. DPTabs

Componente customizado de tabs do Design System DeuPetch usado em múltiplas páginas.

**Características**:

- Tabs com keys constantes (ex: `CUSTOMER_REGISTER`, `CUSTOMER_PETS`)
- Suporte a lazy loading de conteúdo
- Integração com estado de formulário
- Desabilitação condicional (ex: tabs só ativas após salvar)

**Páginas que usam**:

- Formulário de Cliente (9 tabs)
- Wizard NF-e (5 tabs)
- Financeiro (2 tabs)

---

### 2. DPDecisionModal

Modal de confirmação padrão reutilizado em todo o sistema.

**Características**:

- Mensagem customizável
- Botões de confirmar/cancelar
- Callbacks de ação
- Estilos consistentes

**Usado em**:

- Exclusões (produtos, clientes, pets)
- Confirmações de ação (cancelar, finalizar)
- Avisos importantes

---

### 3. Query Modals

Padrão de busca/seleção de entidades usado em formulários.

**Padrão de Nomenclatura**: `Query[Entidade]Modal`

**Exemplos**:

- `QueryCustomerModal` - Buscar e selecionar cliente
- `QueryProductModal` - Buscar e selecionar produto
- `QueryPetModal` - Buscar e selecionar pet
- `QueryDoctorModal` - Buscar e selecionar veterinário
- `QuerySalesModal` - Buscar e selecionar venda

**Características**:

- Tabela com filtros
- Paginação
- Seleção simples ou múltipla
- Callback de seleção

---

### 4. Form Modals

Modais de formulário para criar/editar entidades.

**Padrão de Nomenclatura**:

- `Form[Entidade]Modal` - Formulário completo
- `Edit[Campo]Modal` - Edição de campo específico

**Exemplos**:

- `FormPetModal` - Cadastrar/editar pet completo
- `FormBillToPayModal` - Criar/editar conta a pagar
- `FormRecipeModal` - Criar receita veterinária
- `EditCreditModal` - Editar apenas crédito do cliente
- `EditSaleItemModal` - Editar item específico da venda

**Características**:

- Formulário completo dentro de modal
- Validação de campos
- Submit com loading
- Callback de sucesso

---

## 🏗️ Estrutura de Arquivos

### Organização de Tabs

Tabs geralmente ficam em **subpastas** com nome da tab dentro da página principal:

```
FormCustomer/
├── index.tsx                    # Página principal com DPTabs
├── FormCustomerSingle/          # Tab 1
│   └── index.tsx
├── Pets/                        # Tab 2
│   └── index.tsx
├── Credits/                     # Tab 3
│   └── index.tsx
└── ...demais tabs
```

### Organização de Modais

Modais podem estar em:

**1. Pasta `/modals/` dentro da página**:

```
Sales/
├── pdv.tsx
└── modals/
    ├── PaymentModal.tsx
    ├── EditSaleItemModal.tsx
    └── FinalizeSaleModal.tsx
```

**2. Pasta `/components/` quando compartilhados**:

```
components/
├── DeleteModalDecision.tsx
└── Invoices/
    └── ModalCancelInvoice.tsx
```

**3. Diretamente na pasta da página quando únicos**:

```
SchedulingPage/
├── index.tsx
├── EditSchedulingModal/
│   └── index.tsx
└── DetailSchedulingModal/
    └── index.tsx
```

---

## 🔍 Observações Técnicas

### IDs de Tabs

Tabs usam **constantes** para IDs, geralmente definidas em arquivos de constants:

```typescript
// Exemplo de constants
export const CUSTOMER_TABS = {
  REGISTER: "CUSTOMER_REGISTER",
  PETS: "CUSTOMER_PETS",
  CREDITS: "CUSTOMER_CREDITS",
  // ...
};
```

### Tabs Condicionais

Muitas tabs são **desabilitadas** quando o registro não tem ID (modo criação vs edição):

```typescript
// Exemplo
const isNewCustomer = !customerId;

<DPTabs
  items={[
    { key: "register", label: "Cadastro", children: <RegisterTab /> },
    {
      key: "pets",
      label: "Pets",
      children: <PetsTab />,
      disabled: isNewCustomer, // ← Desabilitado em criação
    },
    // ...
  ]}
/>;
```

### Modais de Decisão Reutilizados

`DPDecisionModal` é reutilizado para **múltiplas confirmações** através de Context:

```typescript
const { openModal } = useDeleteModalDecision();

const handleDelete = () => {
  openModal("Confirmar Exclusão", "Deseja realmente excluir este item?", () => deleteItem());
};
```

### Sistema de Views (Veterinary)

Atendimento Veterinário usa um **sistema de views** ao invés de tabs tradicionais:

- Views são seções da página
- Navegação via menu lateral ou steppers
- Cada view tem seu próprio estado
- Views podem ser visitadas em qualquer ordem

---

## 🔍 Próximas Páginas a Mapear

As seguintes rotas ainda precisam ser analisadas:

### Alta Prioridade

- `/home` - Dashboard
- `/customers` - Lista de clientes
- `/sales` - Lista de vendas
- `/veterinary` - Lista de protocolos veterinários
- `/invoices` - Lista de notas fiscais

### Média Prioridade

- `/reports` - Relatórios
- `/chat` - WhatsApp
- `/orders` - Pedidos
- `/cash-register` - Caixa

### Baixa Prioridade

- `/records/product/:id` - Produto
- `/service-pack/:id` - Pacote de serviços
- `/users/:id` - Usuário
- `/access-profile/:id` - Perfil de acesso
- E outras rotas de cadastros básicos

---

## 🔍 Como Expandir Este Mapeamento

Para mapear novas páginas, use os seguintes comandos no terminal:

```bash
# Entrar no projeto FrontEnd
cd /Users/felipesdl/Documents/Projetos/FrontEnd

# Buscar tabs em uma página específica
grep -n "DPTabs\|Tabs" src/pages/CAMINHO_DA_PAGINA/index.tsx

# Buscar modais em uma página específica
grep -n "Modal" src/pages/CAMINHO_DA_PAGINA/index.tsx

# Listar arquivos de modais em uma pasta
find src/pages/CAMINHO_DA_PAGINA -name "*Modal*"
```

### Exemplo de Análise

```typescript
// Exemplo de implementação encontrada
const items = [
  { key: "tab1", label: "Tab 1", children: <Tab1Content /> },
  { key: "tab2", label: "Tab 2", children: <Tab2Content /> },
];

const [modalOpen, setModalOpen] = useState(false);
```

---

## 📈 Status do Mapeamento

### ✅ Páginas Completas (6)

1. **Formulário de Cliente** - 9 tabs, 5 modais
2. **PDV** - 14 modais
3. **Atendimento Veterinário** - 9 views, 4 modais
4. **Agendamentos** - 5 modais
5. **Wizard de NF-e** - 5 tabs, 7 modais
6. **Financeiro** - 2 tabs, 6 modais

**Total mapeado**: 25 tabs + 45+ modais

### 🔄 Páginas Pendentes (44)

Consulte o documento [Arquitetura e Rotas](./02-arquitetura-rotas.md) para ver a lista completa de rotas do sistema.

---

## 📊 Resumo de Componentes

### Componentes Reutilizáveis Identificados

| Componente            | Tipo  | Uso                | Localização                |
| --------------------- | ----- | ------------------ | -------------------------- |
| `DPTabs`              | Tabs  | Múltiplas páginas  | Design System              |
| `DPDecisionModal`     | Modal | Todo sistema       | Design System              |
| `QueryCustomerModal`  | Modal | Seleção de cliente | pages/Customers/           |
| `QueryProductModal`   | Modal | Seleção de produto | pages/RecordsPage/Product/ |
| `QueryPetModal`       | Modal | Seleção de pet     | pages/Pet/                 |
| `FormPetModal`        | Modal | Form de pet        | pages/Pet/                 |
| `DeleteModalDecision` | Modal | Confirmações       | components/                |

### Padrões de Naming

✅ **Bons padrões identificados**:

- `Query[Entity]Modal` - Busca e seleção
- `Form[Entity]Modal` - Formulários completos
- `Detail[Entity]Modal` - Visualização de detalhes
- `Edit[Field]Modal` - Edição de campo específico

⚠️ **Inconsistências encontradas**:

- Alguns modais usam sufixo `Modal`
- Outros usam prefixo `Modal[Name]`
- Recomendação: Padronizar sempre com sufixo `[Name]Modal`

---

[← Anterior: Arquitetura e Rotas](./02-arquitetura-rotas.md) | [→ Próximo: Problemas e Soluções](./04-problemas-solucoes.md)
