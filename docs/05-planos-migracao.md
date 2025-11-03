---
id: 05-planos-migracao
slug: /planos-migracao
title: 5. Planos de Ação e Migração
---

# 📋 5. Planos de Ação e Migração

[← Anterior: Problemas e Soluções](./04-problemas-solucoes.md)

---

## 📑 Índice deste Documento

Este documento consolida dois planos de ação principais:

1. **[Plano de Ação (4 Fases)](#-plano-de-ação-4-fases)** - Correções gerais do sistema
2. **[Plano TanStack Query](#-plano-de-migração-tanstack-query)** - Migração para React Query

---

# 🚀 PLANO DE AÇÃO (4 Fases)

## 🎯 Objetivo

Este plano detalha **como implementar** todas as melhorias identificadas na análise, organizadas em **4 fases** com tarefas específicas e entregas.

---

## 📊 Visão Geral das Fases

| Fase       | Foco         | Prioridade | Complexidade |
| ---------- | ------------ | ---------- | ------------ |
| **Fase 1** | Segurança    | 🔴 Crítica | Média        |
| **Fase 2** | TypeScript   | 🔴 Crítica | Baixa        |
| **Fase 3** | Consolidação | 🟠 Alta    | Alta         |
| **Fase 4** | Qualidade    | 🟡 Média   | Alta         |

---

## 🚀 Fase 1: Segurança

**Objetivo**: Garantir que sistema está protegido contra acesso não autorizado

**Prioridade**: 🔴 Crítica

### 📋 Tarefas

#### 1.1. Criar Hook useAuth

**Responsável**: Backend/Auth Developer

**Descrição**: Criar hook para gerenciar autenticação

**Arquivo**: `src/contexts/Auth/useAuth.ts`

**Implementação**:

```typescript
import { useContext, useEffect, useState } from "react";
import { AuthContext } from "./AuthContext";
import { refreshToken, verifyToken } from "@/services/api-main/authentication";

export const useAuth = () => {
  const context = useContext(AuthContext);
  const [isLoading, setIsLoading] = useState(true);
  const [isAuthenticated, setIsAuthenticated] = useState(false);

  useEffect(() => {
    const checkAuth = async () => {
      const token = localStorage.getItem("token");

      if (!token) {
        setIsAuthenticated(false);
        setIsLoading(false);
        return;
      }

      try {
        // Verificar se token é válido
        await verifyToken(token);
        setIsAuthenticated(true);
      } catch (error) {
        // Token inválido, tentar refresh
        try {
          const newToken = await refreshToken();
          localStorage.setItem("token", newToken);
          setIsAuthenticated(true);
        } catch (refreshError) {
          // Refresh falhou, limpar token
          localStorage.removeItem("token");
          setIsAuthenticated(false);
        }
      } finally {
        setIsLoading(false);
      }
    };

    checkAuth();
  }, []);

  return {
    ...context,
    isLoading,
    isAuthenticated,
  };
};
```

**Checklist**:

- [ ] Criar arquivo `useAuth.ts`
- [ ] Implementar verificação de token
- [ ] Implementar refresh token
- [ ] Adicionar estados de loading
- [ ] Testar fluxo de autenticação
- [ ] Documentar uso do hook

---

#### 1.2. Criar Componente ProtectedRoute

**Responsável**: Frontend Developer

**Descrição**: Componente para proteger rotas privadas

**Arquivo**: `src/components/ProtectedRoute/index.tsx`

**Implementação**: Ver [Arquitetura e Rotas](./02-arquitetura-rotas.md#-solução-recomendada-protectedroute)

**Checklist**:

- [ ] Criar componente `ProtectedRoute`
- [ ] Adicionar loading state
- [ ] Implementar redirecionamento
- [ ] Adicionar suporte a rotas aninhadas (Outlet)
- [ ] Testar com rotas públicas
- [ ] Testar com rotas privadas
- [ ] Documentar props

---

#### 1.3. Atualizar Rotas com ProtectedRoute

**Responsável**: Frontend Developer

**Descrição**: Envolver todas rotas protegidas com componente

**Checklist**:

- [ ] Importar `ProtectedRoute`
- [ ] Identificar rotas públicas (signin, signup, privacy)
- [ ] Envolver rotas protegidas com `<ProtectedRoute>`
- [ ] Manter providers específicos (Records, Sale, etc)
- [ ] Testar cada rota após mudança
- [ ] Verificar que redirecionamento funciona
- [ ] Atualizar testes de integração

---

#### 1.4. Implementar Refresh Token Automático

**Responsável**: Backend/Auth Developer

**Descrição**: Adicionar interceptor Axios para refresh automático

**Arquivo**: `src/services/api.ts`

**Implementação**:

```typescript
import axios from "axios";
import { refreshToken } from "./api-main/authentication";

const api = axios.create({
  baseURL: import.meta.env.VITE_API_URL,
});

// Request interceptor - adicionar token
api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem("token");
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => Promise.reject(error)
);

// Response interceptor - refresh token se expirado
let isRefreshing = false;
let failedQueue: any[] = [];

const processQueue = (error: any, token: string | null = null) => {
  failedQueue.forEach((prom) => {
    if (error) {
      prom.reject(error);
    } else {
      prom.resolve(token);
    }
  });
  failedQueue = [];
};

api.interceptors.response.use(
  (response) => response,
  async (error) => {
    const originalRequest = error.config;

    if (error.response?.status === 401 && !originalRequest._retry) {
      if (isRefreshing) {
        return new Promise((resolve, reject) => {
          failedQueue.push({ resolve, reject });
        })
          .then((token) => {
            originalRequest.headers.Authorization = `Bearer ${token}`;
            return api(originalRequest);
          })
          .catch((err) => Promise.reject(err));
      }

      originalRequest._retry = true;
      isRefreshing = true;

      try {
        const newToken = await refreshToken();
        localStorage.setItem("token", newToken);
        processQueue(null, newToken);
        originalRequest.headers.Authorization = `Bearer ${newToken}`;
        return api(originalRequest);
      } catch (refreshError) {
        processQueue(refreshError, null);
        localStorage.removeItem("token");
        window.location.href = "/signin";
        return Promise.reject(refreshError);
      } finally {
        isRefreshing = false;
      }
    }

    return Promise.reject(error);
  }
);

export default api;
```

---

#### 1.5. Criar Página NotFoundPage

**Responsável**: Frontend Developer

**Implementação**: Ver [Problemas e Soluções](./04-problemas-solucoes.md#2--falta-de-rota-404)

---

#### 1.6. Testar Fluxo de Autenticação Completo

**Responsável**: QA / Frontend Developer

**Cenários de Teste**:

1. **Login com sucesso**
2. **Login com falha**
3. **Acesso a rota protegida sem autenticação**
4. **Refresh token automático**
5. **Logout**
6. **Rota 404**

---

### 📦 Deliverables Fase 1

- ✅ Hook `useAuth` funcionando
- ✅ Componente `<ProtectedRoute>` criado
- ✅ Todas as 50+ rotas protegidas
- ✅ Página 404 funcionando
- ✅ Refresh token automático
- ✅ Testes E2E passando

### 📊 Métricas de Sucesso Fase 1

| Métrica          | Antes     | Depois       |
| ---------------- | --------- | ------------ |
| Rotas protegidas | 2% (1/50) | 100% (50/50) |
| Rota 404         | ❌        | ✅           |
| Refresh token    | ❌        | ✅           |
| Testes E2E auth  | 0         | 6 cenários   |

---

## 🔷 Fase 2: TypeScript

**Objetivo**: Alcançar 100% TypeScript no projeto

**Prioridade**: 🔴 Crítica

)

### 📋 Tarefas

#### 2.1. Migrar MaskedFormControl.jsx → .tsx

#### 2.2. Migrar DeleteModalDecisionContext.jsx → .tsx

#### 2.3. Migrar authentication.js → .ts

#### 2.4. Migrar userActions.js → .ts

#### 2.5. Verificar e Migrar Outros Arquivos .js

#### 2.6. Testar Após Migração TypeScript

**Detalhes**: Ver [Problemas e Soluções - Problema #3](./04-problemas-solucoes.md#3--arquivos-javascript-em-projeto-typescript)

### 📦 Deliverables Fase 2

- ✅ 100% código TypeScript (0 arquivos .js/.jsx)
- ✅ Todas as interfaces tipadas
- ✅ Type-check passando sem erros
- ✅ Build funcionando

---

## 🔶 Fase 3: Consolidação

**Objetivo**: Eliminar duplicações e inconsistências

**Prioridade**: 🟠 Alta

)

### 📋 Tarefas

#### 3.1. Unificar DPInputDate (1/2/3 → 1) - 8h

#### 3.2. Unificar DPInputNumber/Num - 4h

#### 3.3. Unificar DPFilters (1/2 → 1) - 6h

#### 3.4. Unificar SalesReport (1/2 → 1) - 6h

#### 3.5. Resolver Sale vs SaleContext - 8h

#### 3.6. Corrigir Typos (6 arquivos) - 6h

#### 3.7. Remover SignUpPageOld - 2h

#### 3.8. Testar Integrações - 8h

**Detalhes**: Ver [Problemas e Soluções - Problemas #4-7](./04-problemas-solucoes.md#4--componentes-duplicados-8-casos)

---

## 🔷 Fase 4: Qualidade

**Objetivo**: Melhorar manutenibilidade e documentação

**Prioridade**: 🟡 Média

)

### 📋 Tarefas

#### 4.1. Configurar Storybook - 4h

#### 4.2. Documentar 30 Componentes DS - 16h

#### 4.3. Criar READMEs - 8h

#### 4.4. Configurar Vitest - 4h

#### 4.5. Criar Testes Unitários - 16h

#### 4.6. Configurar ESLint/Prettier - 2h

#### 4.7. Criar Guia de Estilo - 4h

#### 4.8. Code Review Final - 4h

**Detalhes**: Ver [Problemas e Soluções - Problemas #8-10](./04-problemas-solucoes.md#8--falta-de-documentação)

---

## 📊 Ordem de Execução

```
  ├─ Criar useAuth
  ├─ Criar ProtectedRoute
  ├─ Atualizar rotas
  ├─ Refresh token
  ├─ Página 404
  └─ Testes E2E

  ├─ Migrar MaskedFormControl
  ├─ Migrar DeleteModalContext
  ├─ Migrar authentication
  ├─ Migrar userActions
  ├─ Verificar outros .js
  └─ Testar migração

  ├─ Unificar DPInputDate
  ├─ Unificar DPInputNumber
  ├─ Unificar DPFilters
  ├─ Unificar SalesReport
  ├─ Resolver Sale/SaleContext
  ├─ Corrigir typos
  ├─ Remover código antigo
  └─ Testes integração

  ├─ Setup Storybook
  ├─ Documentar componentes
  ├─ Criar READMEs
  ├─ Setup Vitest
  ├─ Criar testes
  ├─ Configurar linting
  ├─ Guia de estilo
  └─ Code review
```

---

## 🎯 Métricas Finais de Sucesso

| Métrica           | Antes | Meta | Status |
| ----------------- | ----- | ---- | ------ |
| **Segurança**     |       |      |        |
| Rotas protegidas  | 2%    | 100% | ⏳     |
| Rota 404          | ❌    | ✅   | ⏳     |
| Refresh token     | ❌    | ✅   | ⏳     |
| **TypeScript**    |       |      |        |
| Arquivos .js/.jsx | 5+    | 0    | ⏳     |
| Type coverage     | ~95%  | 100% | ⏳     |
| **Componentes**   |       |      |        |
| Duplicações       | 8+    | 0    | ⏳     |
| **Documentação**  |       |      |        |
| Storybook         | ❌    | ✅   | ⏳     |
| Stories           | 0     | 30+  | ⏳     |
| **Testes**        |       |      |        |
| Cobertura         | 0%    | 30%+ | ⏳     |
| Testes unitários  | 0     | 50+  | ⏳     |

---

# 🔄 PLANO DE MIGRAÇÃO TANSTACK QUERY

## 📊 Análise Atual do Projeto

### Estatísticas Gerais

| Métrica                                  | Quantidade | Percentual |
| ---------------------------------------- | ---------- | ---------- |
| **Total de arquivos .tsx em pages**      | 220        | 100%       |
| **Arquivos com chamadas de API**         | 129        | 58.6%      |
| **Usando TanStack Query**                | 17         | 13.2%      |
| **SEM TanStack Query (API direta)**      | 118        | **91.5%**  |
| **Total de chamadas API não otimizadas** | ~465       | -          |

### ⚠️ Problema Identificado

**91.5% dos arquivos que fazem chamadas de API ainda usam métodos diretos** (axios.get, axios.post, etc.) ao invés do padrão moderno TanStack Query (React Query), resultando em:

- ❌ Código repetitivo de loading/error states
- ❌ Falta de cache automático
- ❌ Refetch manual e complexo
- ❌ Dificuldade de sincronização de dados
- ❌ Performance inferior
- ❌ Experiência do usuário inconsistente

---

## 🎯 Objetivos da Migração

### Benefícios Esperados

1. **Cache Automático** ✅

   - Redução de chamadas desnecessárias à API
   - Dados disponíveis instantaneamente em navegações

2. **Estados Simplificados** ✅

   - Remover código boilerplate de loading/error
   - Estados gerenciados automaticamente

3. **Refetch Inteligente** ✅

   - Atualização automática quando janela ganha foco
   - Invalidação e refetch programático simplificado

4. **Optimistic Updates** ✅

   - UI responsiva antes da confirmação do servidor
   - Rollback automático em caso de erro

5. **Performance** ✅

   - Parallel queries
   - Deduplicação automática de requests
   - Background refetching

6. **Developer Experience** ✅
   - DevTools para debug
   - Código mais limpo e manutenível
   - Padrão consistente em todo o projeto

---

## 📈 Módulos por Prioridade de Migração

### 🔴 Crítico (Alta frequência de uso + Muitas chamadas API)

| Módulo                          | Arquivos | Chamadas API | Complexidade | Prioridade |
| ------------------------------- | -------- | ------------ | ------------ | ---------- |
| **Sales/PDV**                   | 1        | 24           | 🔴 Alta      | 1          |
| **Invoices/TypingNFeForm**      | 1        | 19           | 🔴 Alta      | 2          |
| **Sales/PaymentModal**          | 1        | 15           | 🟡 Média     | 3          |
| **Order/OrderForm**             | 1        | 15           | 🟡 Média     | 4          |
| **Veterinary/AttendanceReport** | 1        | 13           | 🟡 Média     | 5          |

### 🟡 Alta Prioridade (Módulos complexos)

| Módulo           | Arquivos Pendentes | Impacto                              |
| ---------------- | ------------------ | ------------------------------------ |
| **RecordsPage**  | 25                 | Alto - Cadastros base do sistema     |
| **Veterinary**   | 24                 | Alto - Módulo crítico de atendimento |
| **Customers**    | 12                 | Alto - Gestão de clientes            |
| **InvoicesPage** | 6                  | Médio - Fiscal                       |
| **Sales**        | 6                  | Alto - Core business                 |
| **StockPage**    | 6                  | Médio - Controle de estoque          |

---

## 🔍 Top 20 Arquivos Mais Críticos

Arquivos com maior número de chamadas diretas de API que precisam migração urgente:

```
1.  Sales/pdv.tsx                                    - 24 chamadas
2.  InvoicesPage/TypingNFeForm/index.tsx            - 19 chamadas
3.  Sales/modals/PaymentModal.tsx                    - 15 chamadas
4.  Order/OrderForm/index.tsx                        - 15 chamadas
5.  Veterinary/Attendance/AttendanceReport/index.tsx - 13 chamadas
6.  Veterinary/Attendance/Medication/FormModal.tsx   - 9 chamadas
7.  ReportsPage/DueDateProducts/index.tsx            - 9 chamadas
8.  InvoicesPage/InvoicesIssuedList/index.tsx        - 9 chamadas
9.  Veterinary/PetList/index.tsx                     - 8 chamadas
10. Veterinary/Medication/MedicationList/index.tsx   - 8 chamadas
11. SchedulingPage/SearchScheduling/index.tsx        - 8 chamadas
12. Sales/modals/IssueNFSeInvoiceModal.tsx           - 8 chamadas
13. Veterinary/Attendance/RequestExam/FormModal.tsx  - 7 chamadas
14. Veterinary/Attendance/Recipe/FormRecipeModal.tsx - 7 chamadas
15. StockPage/StockAnalisys/index.tsx                - 7 chamadas
16. Sales/SalesList/index.tsx                        - 7 chamadas
17. Sales/modals/EditSaleItemModal.tsx               - 7 chamadas
18. RecordsPage/Product/ProductList/index.tsx        - 7 chamadas
19. Order/OrderForm/EditItemModal/index.tsx          - 7 chamadas
20. Veterinary/Attendance/AttendanceList/index.tsx   - 6 chamadas
```

---

## 🛠️ Padrões Identificados (Anti-patterns)

### ❌ Padrão Atual (Problemático)

```typescript
// Exemplo típico encontrado no projeto
const [data, setData] = useState([]);
const [loading, setLoading] = useState(false);
const [error, setError] = useState(null);

useEffect(() => {
  const fetchData = async () => {
    setLoading(true);
    try {
      const response = await api.get("/endpoint");
      setData(response.data);
    } catch (err) {
      setError(err);
      toast.error("Erro ao carregar dados");
    } finally {
      setLoading(false);
    }
  };

  fetchData();
}, []);

// Refetch manual complexo
const handleRefresh = () => {
  fetchData(); // Precisa expor a função, gerenciar dependências, etc
};
```

### ✅ Padrão Recomendado (TanStack Query)

```typescript
// Versão otimizada com TanStack Query
const { data, isLoading, error, refetch } = useQuery({
  queryKey: ["endpoint"],
  queryFn: () => api.get("/endpoint").then((res) => res.data),
  staleTime: 5 * 60 * 1000, // 5 minutos
  cacheTime: 10 * 60 * 1000, // 10 minutos
});

// Refetch simples
const handleRefresh = () => refetch();

// Invalidação automática após mutação
const mutation = useMutation({
  mutationFn: (newData) => api.post("/endpoint", newData),
  onSuccess: () => {
    queryClient.invalidateQueries({ queryKey: ["endpoint"] });
  },
});
```

**Redução de código**: ~70% menos linhas
**Benefícios adicionais**: Cache, retry automático, background refetch, estados consistentes

---

## 📋 Plano de Ação Detalhado

### Fase 1: Preparação 

**Objetivo**: Estabelecer infraestrutura e padrões

- [ ] **1.1** Criar guia de migração com exemplos práticos
- [ ] **1.2** Definir convenções de nomenclatura para queryKeys
- [ ] **1.3** Criar utilitários/helpers comuns (queryClient configurado)
- [ ] **1.4** Documentar padrões para queries e mutations
- [ ] **1.5** Setup de React Query DevTools em desenvolvimento

---

### Fase 2: Piloto 

**Objetivo**: Migrar módulos críticos e validar abordagem

#### Fase 1: PDV (Prioridade 1)

- [ ] **2.1** Migrar `Sales/pdv.tsx` (24 chamadas)

#### Fase 2: Wizard NF-e (Prioridade 2)

- [ ] **2.2** Migrar `InvoicesPage/TypingNFeForm/index.tsx` (19 chamadas)

#### Fase 3: Modais de Venda (Prioridade 3-4)

- [ ] **2.3** Migrar `Sales/modals/PaymentModal.tsx` (15 chamadas)
- [ ] **2.4** Migrar `Order/OrderForm/index.tsx` (15 chamadas)

---

### Fase 3: Módulos Complexos 

#### Fase 4-5: RecordsPage (25 arquivos)

- [ ] **3.1** Produtos (7 arquivos)
- [ ] **3.2** Fornecedores (3 arquivos)
- [ ] **3.3** Categorias, Marcas, Espécies (15 arquivos)

#### Fase 6-7: Veterinary (24 arquivos)

- [ ] **3.5** Attendance/AttendanceReport
- [ ] **3.6** Medication forms
- [ ] **3.7** Recipe/RequestExam

#### Fase 8: Customers (12 arquivos)

- [ ] **3.10** FormCustomer e tabs

---

### Fase 4: Módulos Médios 

- [ ] **4.1** InvoicesPage (6 arquivos)
- [ ] **4.2** Sales (6 arquivos restantes)
- [ ] **4.3** StockPage (6 arquivos)
- [ ] **4.4** ReportsPage (5 arquivos)
- [ ] **4.5** Financial (5 arquivos)

---

### Fase 5: Finalização 

- [ ] **5.1** BoardAttendance (3 arquivos)
- [ ] **5.2** Pet (3 arquivos)
- [ ] **5.3** WhatsAppPage (3 arquivos)
- [ ] **5.4** Módulos pequenos (10 arquivos)
- [ ] **5.5** Review e refatoração final
- [ ] **5.6** Documentação atualizada
- [ ] **5.7** Treinamento do time

---

## 🎓 Exemplos de Migração

### Exemplo 1: Query Simples (GET)

#### ❌ Antes

```typescript
const [customers, setCustomers] = useState<ICustomer[]>([]);
const [loading, setLoading] = useState(false);

useEffect(() => {
  const fetchCustomers = async () => {
    setLoading(true);
    try {
      const response = await customerApi.getAll();
      setCustomers(response.data);
    } catch (error) {
      toast.error("Erro ao carregar clientes");
    } finally {
      setLoading(false);
    }
  };

  fetchCustomers();
}, []);
```

#### ✅ Depois

```typescript
const { data: customers = [], isLoading } = useQuery({
  queryKey: ["customers"],
  queryFn: () => customerApi.getAll().then((res) => res.data),
  onError: () => toast.error("Erro ao carregar clientes"),
});
```

---

### Exemplo 2: Mutation com Invalidação (POST/PUT)

#### ❌ Antes

```typescript
const [saving, setSaving] = useState(false);

const handleSave = async (data: ICustomer) => {
  setSaving(true);
  try {
    await customerApi.create(data);
    toast.success("Cliente criado com sucesso");
    fetchCustomers(); // Refetch manual
    onClose();
  } catch (error) {
    toast.error("Erro ao criar cliente");
  } finally {
    setSaving(false);
  }
};
```

#### ✅ Depois

```typescript
const queryClient = useQueryClient();

const { mutate: createCustomer, isLoading: saving } = useMutation({
  mutationFn: (data: ICustomer) => customerApi.create(data),
  onSuccess: () => {
    toast.success("Cliente criado com sucesso");
    queryClient.invalidateQueries({ queryKey: ["customers"] });
    onClose();
  },
  onError: () => toast.error("Erro ao criar cliente"),
});

const handleSave = (data: ICustomer) => createCustomer(data);
```

---

### Exemplo 3: Query com Parâmetros

#### ❌ Antes

```typescript
const [customer, setCustomer] = useState<ICustomer | null>(null);
const [loading, setLoading] = useState(false);

useEffect(() => {
  if (!customerId) return;

  const fetchCustomer = async () => {
    setLoading(true);
    try {
      const response = await customerApi.getById(customerId);
      setCustomer(response.data);
    } catch (error) {
      toast.error("Erro ao carregar cliente");
    } finally {
      setLoading(false);
    }
  };

  fetchCustomer();
}, [customerId]);
```

#### ✅ Depois

```typescript
const { data: customer, isLoading } = useQuery({
  queryKey: ["customers", customerId],
  queryFn: () => customerApi.getById(customerId!).then((res) => res.data),
  enabled: !!customerId, // Só executa se customerId existir
  onError: () => toast.error("Erro ao carregar cliente"),
});
```

---

### Exemplo 4: Optimistic Update

#### ❌ Antes

```typescript
const handleToggleActive = async (id: string) => {
  try {
    await customerApi.toggleActive(id);
    fetchCustomers(); // Refetch completo (lento)
  } catch (error) {
    toast.error("Erro ao atualizar cliente");
  }
};
```

#### ✅ Depois

```typescript
const { mutate: toggleActive } = useMutation({
  mutationFn: (id: string) => customerApi.toggleActive(id),
  onMutate: async (id) => {
    await queryClient.cancelQueries({ queryKey: ["customers"] });
    const previousCustomers = queryClient.getQueryData(["customers"]);

    queryClient.setQueryData(["customers"], (old: ICustomer[]) => old.map((c) => (c.id === id ? { ...c, active: !c.active } : c)));

    return { previousCustomers };
  },
  onError: (err, id, context) => {
    queryClient.setQueryData(["customers"], context.previousCustomers);
    toast.error("Erro ao atualizar cliente");
  },
  onSettled: () => {
    queryClient.invalidateQueries({ queryKey: ["customers"] });
  },
});
```

---

## 🔧 Configuração Recomendada

### QueryClient Global

```typescript
// src/lib/queryClient.ts
import { QueryClient } from "@tanstack/react-query";

export const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      staleTime: 5 * 60 * 1000, // 5 minutos
      cacheTime: 10 * 60 * 1000, // 10 minutos
      retry: 2,
      refetchOnWindowFocus: true,
      refetchOnReconnect: true,
    },
    mutations: {
      retry: 1,
    },
  },
});
```

### Convenções de QueryKey

```typescript
// Padrão: [recurso, ...filtros/params]

// Listagens
["customers"][("customers", { active: true })][("products", { category: "food" })][
  // Detalhes
  ("customers", customerId)
][("products", productId)][
  // Relacionamentos
  ("customers", customerId, "pets")
][("customers", customerId, "sales")][
  // Agregações
  ("dashboard", "sales-summary", { startDate, endDate })
];
```

---

## 📊 Métricas de Sucesso

### Quantitativas

| Métrica                      | Antes    | Meta       | Como Medir             |
| ---------------------------- | -------- | ---------- | ---------------------- |
| Arquivos com TanStack Query  | 17 (13%) | 129 (100%) | Grep + contagem        |
| Linhas de código boilerplate | ~2000    | ~600       | Diff antes/depois      |
| Tempo médio de carregamento  | -        | -30%       | Performance monitoring |
| Requests duplicados          | -        | -50%       | Network tab            |
| Bugs relacionados a estado   | -        | -40%       | Issue tracking         |

### Qualitativas

- ✅ Developer Experience melhorada
- ✅ Código mais legível e manutenível
- ✅ Debugging facilitado (React Query DevTools)
- ✅ Padrão consistente em todo o codebase
- ✅ Onboarding mais rápido para novos devs

---

## ⚠️ Riscos e Mitigações

| Risco                         | Probabilidade | Impacto | Mitigação                           |
| ----------------------------- | ------------- | ------- | ----------------------------------- |
| Regressões funcionais         | Média         | Alto    | Testes extensivos, migração gradual |
| Curva de aprendizado          | Baixa         | Médio   | Documentação, pair programming      |
| Performance inicialmente pior | Baixa         | Baixo   | Configuração adequada de cache      |
| Conflitos de merge            | Alta          | Baixo   | Comunicação, PRs pequenos           |

---

## 📅 Cronograma Estimado

```
```

**Total estimado**: 12 semanas (3 meses)

---

## 📞 Próximos Passos

1. ✅ **Aprovação do plano** - Revisar com time e stakeholders
2. [ ] **Criar branch de migração** - `feature/tanstack-query-migration`
3. [ ] **Setup inicial** - QueryClient, DevTools, documentação
4. [ ] **Piloto PDV** - Primeira migração completa
5. [ ] **Review e ajustes** - Validar abordagem antes de escalar

---

[← Anterior: Problemas e Soluções](./04-problemas-solucoes.md)
