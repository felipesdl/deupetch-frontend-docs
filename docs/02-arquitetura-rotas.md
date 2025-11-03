---
id: 02-arquitetura-rotas
slug: /arquitetura-rotas
title: 2. Arquitetura e Rotas
---

# 🗺️ 2. Arquitetura e Rotas

[← Anterior: Visão Geral](./01-visao-geral.md) | [→ Próximo: Componentes e UI](./03-componentes-ui.md)

---

## 📊 Visão Geral

O sistema possui **50+ rotas** organizadas em **4 layers de profundidade**, utilizando **React Router v6**.

### Estatísticas

| Métrica                        | Quantidade        |
| ------------------------------ | ----------------- |
| **Total de Rotas**             | 50+ rotas         |
| **Rotas Públicas (Layer 0)**   | 5 rotas           |
| **Rotas Principais (Layer 1)** | 23 rotas          |
| **Rotas com ID (Layer 2)**     | 19 rotas          |
| **Rotas Compostas (Layer 3)**  | 3 rotas           |
| **Rotas COM Provider**         | 16 rotas (32%)    |
| **Rotas SEM Provider**         | 34 rotas (68%) ⚠️ |
| **Rotas Protegidas**           | ~1 rota (2%) 🔴   |

---

## 🚨 PROBLEMAS CRÍTICOS

### 1. Falta de Proteção de Rotas

```typescript
❌ PROBLEMA CRÍTICO:
// Apenas a rota "/" verifica token
const token = localStorage.getItem(LS_TOKEN);
<Route path="/" element={!token ? <LoginPage /> : <Navigate to="/home" />} />

// TODAS as outras rotas NÃO verificam autenticação!
<Route path="/home" element={<Home />} /> // ← Acesso direto sem verificação!
<Route path="/sales" element={<SaleList />} /> // ← Acesso direto!
<Route path="/customer" element={<Customers />} /> // ← Acesso direto!
```

**Impacto**:

- 🔴 Usuário não autenticado pode acessar **qualquer rota** digitando URL diretamente
- 🔴 Token expirado continua dando acesso
- 🔴 Sem refresh de token
- 🔴 Dados sensíveis expostos

**Risco**: **CRÍTICO** - Vulnerabilidade de segurança grave

### 2. Falta de Rota 404

```typescript
❌ PROBLEMA:
<Routes>
  {/* todas as rotas */}
  {/* 404 */}  ← Apenas comentário, sem implementação!
</Routes>
```

**Impacto**:

- Usuário não recebe feedback ao acessar rota inexistente
- UX ruim

### 3. Rotas Duplicadas

```typescript
⚠️ DUPLICAÇÃO:
/signup          → Signup (nova)
/registration    → SignUpPageOLD (antiga) ⚠️ DEPRECADA

Ação: Remover /registration após migração completa
```

---

## 📊 LAYER 0: Rotas Públicas (5 rotas)

Rotas acessíveis **sem autenticação**.

```
🌐 PÚBLICAS

├── /                            → LoginPage (ou redirect /home se auth)
├── /signin                      → LoginPage + GTM
├── /signup                      → Signup + GTM
├── /registration                → SignUpPageOLD + GTM ⚠️ DEPRECADO
└── /privacy-police-whatsapp     → PrivacyPoliceWhatsapp
```

---

## 📊 LAYER 1: Rotas Principais (23 rotas)

Rotas **principais do sistema**, acessíveis diretamente do menu.
⚠️ **TODAS sem verificação de autenticação!**

### 🏠 Core (5 rotas)

```
├── /home                        → Home
├── /dashboard                   → Dashboard
├── /settings                    → SettingsPage
├── /petshop                     → PetShopPage
└── /signature                   → SignaturePage
```

### 👤 Perfil e Senha (3 rotas)

```
├── /editprofile                 → EditProfilePage + AuthProvider
├── /updatepassword              → UpdatePasswordPage
└── /changepassword              → ChangePasswordPage
```

### 📋 Cadastros (3 rotas)

```
├── /records                     → RecordsPage + RecordsProvider
├── /customer                    → Customers
└── /users                       → UserPage
```

### 💼 Operacional (6 rotas)

```
├── /sales                       → SaleList + SaleProviderV2
├── /orders                      → Orders
├── /scheduling                  → SchedulingPage + SchedulerProvider
├── /board-attendance            → BoardAttendance
├── /cash-register               → ListCashRegister
└── /full-screen-scheduler       → DPScheduler + SchedulerProvider
```

### 🏥 Veterinário (1 rota)

```
└── /veterinary                  → Protocol (Lista protocolos)
```

### 💰 Fiscal e Financeiro (4 rotas)

```
├── /invoices                    → InvoicesPage + InvoicesProvider
├── /invoices-import             → FormImportPage + InvoicesProvider
├── /invoices-edit               → TypingNFeForm
├── /financial                   → FinancialPage
└── /stock-movement              → StockPage
```

### 📊 Análise (1 rota)

```
└── /reports                     → ReportsPage + ReportsProvider
```

### 💬 Comunicação (1 rota)

```
└── /chat                        → WhatsAppPage + ChatProvider
```

---

## 📊 LAYER 2: Rotas com ID (19 rotas)

Rotas de **detalhe/edição**, geralmente com `:id` no path.
Acessadas a partir de listas ou ações.

### 👥 Cadastros (8 rotas)

```
📝 CLIENTES
├── /customer/:id                → CustomerFormPage + RecordsProvider
├── /customer/newclient          → CustomerFormPage + RecordsProvider
└── /customer/pets/:id           → DetailPet

📦 PRODUTOS
├── /records/product             → ProductForm (novo)
└── /records/product/:id         → ProductForm (edição)

📦 PACOTES
├── /service-pack                → ServicePackForm + RecordsProvider (novo)
└── /service-pack/:id            → ServicePackForm + RecordsProvider (edição)

👤 USUÁRIOS
├── /users/new                   → FormPage (novo)
└── /users/:id                   → FormPage (edição)

🔑 PERFIS ACESSO
├── /access-profile/new          → FormAccessProfilePage
└── /access-profile/:id          → FormAccessProfilePage

📋 TRIBUTAÇÃO
└── /taxation-rule/:id           → TaxationRuleFormPage
```

### 💼 Operacional (5 rotas)

```
🛒 VENDAS (PDV)
├── /sales/pdv                   → Pdv + SaleProviderV2 (novo)
└── /sales/pdv/:id               → Pdv + SaleProviderV2 (edição)

📋 PEDIDOS
├── /orders/edit                 → OrderForm (novo)
└── /orders/edit/:id             → OrderForm (edição)

💰 CAIXA
└── /cash-register/:id           → InformationCashRegister
```

### 🏥 Veterinário (2 rotas)

```
├── /veterinary/attendance       → Attendance (novo atendimento)
└── /veterinary/attendance/:id   → Attendance (atendimento específico)
```

### 🧾 Fiscal (4 rotas)

```
├── /invoices/:invoiceId         → TypingNFeForm
├── /invoices-import/:invoiceId  → FormImportPage + InvoicesProvider
└── /taxation-rule/:id           → TaxationRuleFormPage
```

---

## 📊 LAYER 3: Rotas Compostas (3 rotas)

Rotas com **múltiplos segmentos**, navegação profunda.

```
💰 CAIXA (3 níveis)
├── /cash-register               → Lista caixas
├── /cash-register/:id           → Informações do caixa
└── /cash-register/:id/closing   → Fechamento do caixa

👥 CLIENTES (3 níveis)
├── /customer                    → Lista clientes
├── /customer/:id                → Formulário cliente
└── /customer/pets/:id           → Detalhe do pet

🏥 VETERINÁRIO (3 níveis)
├── /veterinary                  → Lista protocolos
├── /veterinary/attendance       → Novo atendimento
└── /veterinary/attendance/:id   → Atendimento específico
```

---

## 🔄 Análise: Rotas com Context/Provider

### Rotas COM Provider (16 rotas - 32%)

```typescript
// MAPEAMENTO: Rota → Provider

AuthProvider (1 rota)
└── /editprofile

RecordsProvider (5 rotas)
├── /records
├── /service-pack
├── /service-pack/:id
├── /customer/newclient
└── /customer/:id

InvoicesProvider (3 rotas)
├── /invoices
├── /invoices-import
└── /invoices-import/:invoiceId

SaleProviderV2 (3 rotas)
├── /sales
├── /sales/pdv
└── /sales/pdv/:id

SchedulerProvider (2 rotas)
├── /scheduling
└── /full-screen-scheduler

ReportsProvider (1 rota)
└── /reports

ChatProvider (1 rota)
└── /chat
```

### ⚠️ Rotas SEM Provider (34 rotas - 68%)

**ATENÇÃO**: Estas rotas **não têm Context Provider** específico!

#### Autenticação (5 rotas)

```
├── /
├── /signin
├── /signup
├── /registration
└── /privacy-police-whatsapp
```

#### Senha (3 rotas)

```
├── /updatepassword
├── /changepassword
└── (senha está em AuthProvider apenas em /editprofile)
```

#### Core (4 rotas)

```
├── /home
├── /dashboard
├── /settings
└── /petshop
```

#### Operacional (8 rotas)

```
├── /orders
├── /orders/edit
├── /orders/edit/:id
├── /board-attendance
├── /cash-register
├── /cash-register/:id
├── /cash-register/:id/closing
└── /signature
```

#### Cadastros (8 rotas)

```
├── /records/product
├── /records/product/:id
├── /customer/pets/:id
├── /users/new
├── /users/:id
├── /access-profile/new
├── /access-profile/:id
└── /customer (sem provider, mas deveria ter?)
```

#### Veterinário (3 rotas)

```
├── /veterinary
├── /veterinary/attendance
└── /veterinary/attendance/:id
```

#### Fiscal (4 rotas)

```
├── /invoices-edit
├── /invoices/:invoiceId
├── /taxation-rule
└── /taxation-rule/:id
```

#### Outros (2 rotas)

```
├── /stock-movement
└── /financial
```

---

## 💡 SOLUÇÃO RECOMENDADA: ProtectedRoute

### Implementação Sugerida

```typescript
// components/ProtectedRoute.tsx
import { Navigate, Outlet } from "react-router-dom";
import { useAuth } from "@/contexts/Auth";
import { LoadingPage } from "@/pages/LoadingPage";

interface ProtectedRouteProps {
  children?: React.ReactNode;
  requireAuth?: boolean;
}

export const ProtectedRoute = ({ children, requireAuth = true }: ProtectedRouteProps) => {
  const { isAuthenticated, isLoading } = useAuth();

  if (isLoading) {
    return <LoadingPage />;
  }

  if (requireAuth && !isAuthenticated) {
    return <Navigate to="/signin" replace />;
  }

  return children ? <>{children}</> : <Outlet />;
};
```

### Uso nas Rotas

```typescript
// routes/index.tsx
import { ProtectedRoute } from "@/components/ProtectedRoute";
import { Layout } from "@/components/Layouts/default";

<Routes>
  {/* ============ ROTAS PÚBLICAS ============ */}
  <Route path="/signin" element={<LoginPage />} />
  <Route path="/signup" element={<Signup />} />
  <Route path="/privacy-police-whatsapp" element={<PrivacyPolice />} />

  {/* ============ ROTAS PROTEGIDAS ============ */}
  <Route
    element={
      <ProtectedRoute>
        <Layout />
      </ProtectedRoute>
    }
  >
    {/* Core */}
    <Route path="/home" element={<Home />} />
    <Route path="/dashboard" element={<Dashboard />} />

    {/* Cadastros */}
    <Route path="/customer" element={<Customers />} />
    <Route
      path="/customer/:id"
      element={
        <RecordsProvider>
          <CustomerFormPage />
        </RecordsProvider>
      }
    />

    {/* ... demais rotas */}
  </Route>

  {/* ============ ROTA 404 ============ */}
  <Route path="*" element={<NotFoundPage />} />
</Routes>;
```

### Implementar Hook useAuth

```typescript
// contexts/Auth/useAuth.ts
import { useContext, useEffect, useState } from "react";
import { AuthContext } from "./AuthContext";
import { refreshToken } from "@/services/api-main/authentication";

export const useAuth = () => {
  const context = useContext(AuthContext);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    const checkAuth = async () => {
      const token = localStorage.getItem("token");

      if (!token) {
        setIsLoading(false);
        return;
      }

      try {
        // Verificar se token é válido
        await refreshToken();
        setIsLoading(false);
      } catch (error) {
        // Token inválido, limpar
        localStorage.removeItem("token");
        setIsLoading(false);
      }
    };

    checkAuth();
  }, []);

  return {
    ...context,
    isLoading,
  };
};
```

---

## 📊 Matriz de Navegação por Complexidade

| Rota                         | Layer | Provider  | Complexidade  | Observações         |
| ---------------------------- | ----- | --------- | ------------- | ------------------- |
| `/signin`                    | 0     | -         | 🟢 Baixa      | Pública             |
| `/home`                      | 1     | -         | 🟡 Média      | Dashboard cards     |
| `/dashboard`                 | 1     | -         | 🔴 Muito Alta | Múltiplos gráficos  |
| `/customer`                  | 1     | -         | 🟡 Média      | Lista               |
| `/customer/:id`              | 2     | Records   | 🔴 Muito Alta | 9 tabs complexas    |
| `/sales/pdv`                 | 2     | SaleV2    | 🔴 Muito Alta | PDV real-time       |
| `/scheduling`                | 1     | Scheduler | 🔴 Muito Alta | DnD, recorrência    |
| `/veterinary/attendance/:id` | 2     | -         | 🔴 Muito Alta | Prontuário completo |
| `/invoices-edit`             | 1     | -         | 🔴 Muito Alta | Wizard 5 steps      |
| `/chat`                      | 1     | Chat      | 🔴 Muito Alta | Real-time chat      |

---

## 🎯 Resumo e Próximos Passos

### ✅ Estrutura Atual

- 50+ rotas bem organizadas
- Layers de profundidade claros (0-3)
- Separação público vs protegido (conceitual)

### 🔴 Problemas Críticos

1. **98% das rotas desprotegidas**
2. **Sem rota 404**
3. **68% rotas sem provider** (pode causar erros)
4. **Rotas duplicadas** (/signup vs /registration)

### 💡 Ações Imediatas

1. ✅ Implementar `<ProtectedRoute>`
2. ✅ Adicionar rota 404
3. ✅ Implementar `useAuth` com loading
4. ✅ Adicionar refresh token
5. ✅ Remover rota `/registration` deprecated

### 📋 Checklist de Implementação

```
Segurança:
[ ] Criar componente <ProtectedRoute>
[ ] Criar hook useAuth com verificação
[ ] Implementar refresh token no interceptor
[ ] Envolver rotas protegidas com <ProtectedRoute>
[ ] Adicionar <LoadingPage> durante verificação
[ ] Testar fluxo: login → navegação → expiração → redirect

404:
[ ] Criar página <NotFoundPage>
[ ] Adicionar <Route path="*" element={<NotFoundPage />} />
[ ] Testar navegação para rota inexistente

Limpeza:
[ ] Remover rota /registration
[ ] Redirecionar /registration → /signup
[ ] Atualizar links no sistema
```

---

[← Anterior: Visão Geral](./01-visao-geral.md) | [→ Próximo: Componentes e UI](./03-componentes-ui.md)
