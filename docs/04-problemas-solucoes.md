---
id: 04-problemas-solucoes
slug: /problemas-solucoes
title: 4. Problemas e Soluções
---

# 🚨 4. Problemas Identificados e Soluções

[← Anterior: Componentes e UI](./03-componentes-ui.md) | [→ Próximo: Planos de Migração](./05-planos-migracao.md)

---

## 📋 Visão Geral

Este documento lista **todos os problemas identificados** na análise, organizados por **prioridade** e **categoria**, com soluções práticas detalhadas.

### Resumo por Prioridade

| Prioridade     | Quantidade  | Impacto                     |
| -------------- | ----------- | --------------------------- |
| 🔴 **Crítica** | 3 problemas | Segurança, Bloqueante       |
| 🟠 **Alta**    | 4 problemas | Manutenibilidade, Tech Debt |
| 🟡 **Média**   | 3 problemas | Qualidade, Organização      |

---

## 🔴 CRÍTICOS (Segurança e Estabilidade)

### 1. 🔴 Rotas Desprotegidas

**Status**: 98% das rotas sem verificação de autenticação

**Localização**: `src/routes/index.tsx`

**Problema**:

```typescript
// Apenas a rota "/" verifica token
const token = localStorage.getItem(LS_TOKEN);
<Route path="/" element={!token ? <LoginPage /> : <Navigate to="/home" />} />

// TODAS as outras 50+ rotas NÃO verificam autenticação!
<Route path="/home" element={<Home />} /> // ← Vulnerável!
<Route path="/sales" element={<SaleList />} /> // ← Vulnerável!
<Route path="/customer" element={<Customers />} /> // ← Vulnerável!
```

**Impacto**:

- 🔴 **CRÍTICO**: Usuário não autenticado pode acessar **qualquer rota** digitando URL
- 🔴 Token expirado continua dando acesso
- 🔴 Sem refresh de token automático
- 🔴 Dados sensíveis (clientes, vendas, financeiro) expostos

**Risco**: **ALTO** - Vulnerabilidade de segurança grave

**Solução**:

1. Criar componente `<ProtectedRoute>`
2. Envolver todas rotas protegidas
3. Implementar verificação de token
4. Adicionar refresh token automático
5. Redirecionar para `/signin` se não autenticado

**Referência**: Ver [Arquitetura e Rotas - Solução ProtectedRoute](./02-arquitetura-rotas.md#-solução-recomendada-protectedroute)

---

### 2. 🔴 Falta de Rota 404

**Status**: Apenas comentário, sem implementação

**Localização**: `src/routes/index.tsx`

**Problema**:

```typescript
<Routes>
  {/* todas as rotas */}
  {/* 404 */} ← Apenas comentário!
</Routes>
```

**Impacto**:

- Usuário não recebe feedback ao acessar rota inexistente
- Página em branco ou erro genérico
- UX ruim
- Dificulta debug

**Solução**:

```typescript
<Routes>
  {/* todas as rotas */}
  <Route path="*" element={<NotFoundPage />} />
</Routes>
```

---

### 3. 🔴 Arquivos JavaScript em Projeto TypeScript

**Status**: 5+ arquivos `.js/.jsx` identificados

**Localização**:

- `src/components/MaskedFormControl/index.jsx` ⚠️
- `src/contexts/Modal/DeleteModalDecisionContext.jsx` ⚠️
- `src/services/api-main/authentication.js` ⚠️
- `src/services/api-main/userActions.js` ⚠️
- Possível outros em services/

**Problema**:

```javascript
// MaskedFormControl/index.jsx
export default function MaskedFormControl({ ... }) {
  // Código sem tipagem!
}
```

**Impacto**:

- Perda de **type safety**
- Erros só descobertos em runtime
- Dificulta refatoração
- Inconsistência no projeto
- Aumenta chance de bugs

**Solução**:
Migrar cada arquivo para TypeScript:

```typescript
// MaskedFormControl/index.tsx
interface MaskedFormControlProps {
  mask: string;
  value: string;
  onChange: (value: string) => void;
  // ... demais props
}

export const MaskedFormControl: React.FC<MaskedFormControlProps> = ({ mask, value, onChange, ...props }) => {
  // Código tipado
};
```

---

## 🟠 IMPORTANTES (Manutenibilidade)

### 4. 🟠 Componentes Duplicados (8+ casos)

**Status**: Múltiplas versões do mesmo componente

**Localização**: `src/ds-deupetch/`

**Casos Identificados**:

#### 4.1. DPInputDate (3 versões!)

```
ds-deupetch/DPInputs/
├── DPInputDate/       # Versão 1
├── DPInputDate2/      # Versão 2 ⚠️
└── DPInputDate3/      # Versão 3 ⚠️
```

**Problema**: Desenvolvedor não sabe qual usar

#### 4.2. DPInputNumber (2 versões)

```
├── DPInputNumber/
└── DPInputNum/        # ⚠️ Nome abreviado
```

#### 4.3. DPInputCpfCnpj (2 versões)

```
├── DPInputCpfCnpj/    # Dinâmico (CPF ou CNPJ)
└── DPInputCnpj/       # ⚠️ Apenas CNPJ
```

#### 4.4. DPFilters (2 versões)

```
Filters/
├── DPFilters/
└── DPFilters2/        # ⚠️ Nova versão?
```

#### 4.5. SalesReport (2 versões)

```
components/Reports/
├── SalesReport/
└── SalesReport2/      # ⚠️
```

**Impacto**:

- Confusão sobre qual componente usar
- Código duplicado (manutenção dobrada)
- Bundle size maior
- Possível inconsistência de comportamento

**Solução**:
Consolidar em versão única com **variants**:

```typescript
// DPInputDate.tsx - UNIFICADO
interface DPInputDateProps {
  variant?: "simple" | "range" | "datetime";
  // ou
  // variant?: 'v1' | 'v2' | 'v3';
  // ... demais props
}

export const DPInputDate: React.FC<DPInputDateProps> = ({ variant = "simple", ...props }) => {
  switch (variant) {
    case "range":
      return <InternalDateRange {...props} />;
    case "datetime":
      return <InternalDateTime {...props} />;
    default:
      return <InternalDateSimple {...props} />;
  }
};
```

---

### 5. 🟠 Contexts Duplicados

**Status**: Sale/ e SaleContext/ - dois contexts para vendas

**Localização**: `src/contexts/`

**Problema**:

```
contexts/
├── Sale/              # Context antigo
│   ├── SaleProvider.tsx
│   └── types.ts
└── SaleContext/       # Context novo (SaleProviderV2)
    ├── SaleContext.tsx
    └── types.ts
```

**Uso nas Rotas**:

```typescript
// Algumas rotas usam SaleProvider
// Outras usam SaleProviderV2
// Estados podem ficar dessincronizados!
```

**Impacto**:

- Confusão sobre qual usar
- Estados separados (inconsistência)
- Manutenção duplicada
- Possível conflito de dados

**Investigar**:

- Qual a diferença entre os dois?
- Por que foi criado o segundo?
- Qual deve ser mantido?
- Há plano de migração?

**Solução**:

1. Identificar diferenças entre Sale e SaleContext
2. Decidir qual manter (provavelmente SaleContext/SaleProviderV2)
3. Migrar todas as páginas para versão escolhida
4. Remover context deprecated
5. Atualizar documentação

---

### 6. 🟠 Typos em Nomes de Arquivos

**Status**: 6+ arquivos com erros de digitação

**Casos Identificados**:

```
❌ components/TashButton/          → ✅ TrashButton
❌ components/PetShop/Fiscal/FIlesTab/  → ✅ FilesTab
❌ components/CashRegister/TranferCashRegister/  → ✅ TransferCashRegister
❌ services/api-main/productVanciment.ts  → ✅ productExpiration.ts
❌ components/Invoices/Issued/FormSyncronize...  → ✅ FormSynchronize...
```

**Impacto**:

- Confusão ao buscar código
- Dificulta manutenção
- Parece falta de profissionalismo
- Pode causar mal-entendidos

**Solução**:
Renomear com cuidado:

1. Verificar todos os imports do arquivo
2. Renomear arquivo
3. Atualizar imports em todos os lugares
4. Testar aplicação

**Ferramenta**: Use refactor do VSCode (F2) para renomear com segurança

---

### 7. 🟠 Rotas Duplicadas/Deprecated

**Status**: Rota antiga não removida

**Problema**:

```typescript
<Route path="/signup" element={<Signup />} />          // ✅ Nova
<Route path="/registration" element={<SignUpPageOLD />} />  // ❌ Antiga
```

**Impacto**:

- Duas páginas de signup para manter
- Usuários podem usar rota errada
- Manutenção desnecessária

**Solução**:

```typescript
// 1. Verificar se alguém usa /registration
// 2. Adicionar redirect temporário
<Route path="/registration" element={<Navigate to="/signup" replace />} />

// 3. Após período de transição, remover completamente
// 4. Remover pasta SignUpPageOld/
```

---

## 🟡 MELHORIAS (Qualidade e Organização)

### 8. 🟡 Falta de Documentação

**Status**: Sem Storybook, sem README, props não documentadas

**Problemas**:

#### 8.1. Sem Storybook

- Design System com 30+ componentes não documentados
- Desenvolvedor precisa ler código-fonte para entender uso
- Dificulta onboarding de novos devs

#### 8.2. Sem README

- Pastas complexas sem explicação
- Componentes sem exemplos de uso
- Regras de negócio não documentadas

#### 8.3. Props não documentadas

```typescript
// Sem JSDoc
export const DPInputDate = ({ value, onChange, ...props }) => {
  // Quais props são aceitas?
  // Qual formato de value?
  // onChange retorna o quê?
};
```

**Solução**:

**Fase 1: Storybook** (Prioridade)

```bash
# Instalar Storybook
npx storybook@latest init

# Criar stories para componentes DS
# ds-deupetch/DPInputs/DPInputDate/DPInputDate.stories.tsx
```

**Fase 2: JSDoc**

```typescript
/**
 * Input de data com suporte a range e datetime
 * @param value - Data no formato YYYY-MM-DD
 * @param onChange - Callback quando data muda
 * @param variant - Tipo de input: 'simple' | 'range' | 'datetime'
 * @example
 * <DPInputDate
 *   value="2024-11-02"
 *   onChange={(date) => console.log(date)}
 *   variant="simple"
 * />
 */
export const DPInputDate: React.FC<DPInputDateProps> = ({ ... }) => {
```

**Fase 3: READMEs**

```markdown
# components/Invoices/README.md

## Estrutura

- Import/ - Importação de XML de notas fiscais
- Issued/ - Emissão de NF-e, NFC-e, NFS-e

## Fluxo de Importação

1. Upload do XML
2. Validação SEFAZ
3. Sincronização produtos
4. Confirmação
```

---

### 9. 🟡 Sem Testes

**Status**: 0% cobertura de testes

**Problema**:

- Nenhum arquivo `.test.ts` ou `.spec.ts` encontrado
- Medo de refatorar (pode quebrar)
- Bugs só descobertos em produção
- Regressões frequentes

**Impacto**:

- Alto risco em mudanças
- Tempo gasto em testes manuais
- Bugs em produção
- Baixa confiança no código

**Solução**:

**Fase 1: Setup** (Prioridade)

```bash
# Instalar Vitest + React Testing Library
npm install -D vitest @testing-library/react @testing-library/jest-dom
```

**Fase 2: Testes Críticos**
Começar pelos componentes mais usados:

- DPInputDate
- DPInputText
- DPTable
- ProtectedRoute (após criar)

**Fase 3: Testes de Integração**

- Login flow
- Venda flow (PDV)
- Emissão NF flow

**Exemplo**:

```typescript
// DPInputDate.test.tsx
import { render, screen, fireEvent } from "@testing-library/react";
import { DPInputDate } from "./DPInputDate";

describe("DPInputDate", () => {
  it("deve renderizar input de data", () => {
    render(<DPInputDate value="" onChange={() => {}} />);
    const input = screen.getByRole("textbox");
    expect(input).toBeInTheDocument();
  });

  it("deve chamar onChange quando data muda", () => {
    const handleChange = vi.fn();
    render(<DPInputDate value="" onChange={handleChange} />);

    const input = screen.getByRole("textbox");
    fireEvent.change(input, { target: { value: "2024-11-02" } });

    expect(handleChange).toHaveBeenCalledWith("2024-11-02");
  });
});
```

---

### 10. 🟡 Naming Inconsistente

**Status**: Múltiplos padrões de nomenclatura

**Problemas Identificados**:

#### 10.1. Provider vs Context

```
✅ Com "Provider":
- RecordsProvider
- InvoicesProvider
- ChatProvider

❓ Com "Context":
- SaleContext
- BookingContext
- CashRegisterContext

⚠️ Misturado:
- SaleProvider (em Sale/)
- SaleContext (em SaleContext/)
```

**Padrão Recomendado**: Usar sempre `[Domínio]Provider`

#### 10.2. Extensão .ts vs .d.ts

```
❌ Misturado:
- ICst.d.ts
- ICity.d.ts
- user.d.ts

vs

- ISale.ts
- IProduct.ts
```

**Regra**:

- `.d.ts` → apenas para declarações de tipos de libs externas
- `.ts` → para todos os tipos do projeto

#### 10.3. Ordem de Palavras em Modais

```
Variações encontradas:
- EditModalPayment
- ModalPayment
- PaymentModal
- PaymentFormModal
```

**Padrão Recomendado**:

- `PaymentModal` - modal simples
- `PaymentFormModal` - modal com form
- `PaymentListModal` - modal de listagem

**Solução**:
Criar **Guia de Estilo** (`docs/STYLE_GUIDE.md`):

```markdown
# Guia de Estilo - FrontEnd

## Nomenclatura

### Contexts

Padrão: `[Domínio]Provider.tsx`
Exemplo: `SaleProvider.tsx`, `CustomerProvider.tsx`

### Componentes

Padrão: PascalCase
Exemplo: `CustomerCard.tsx`, `SalesList.tsx`

### Modais

Padrão: `[Domínio][Tipo]Modal.tsx`
Tipos: Form, List, Detail, Confirm
Exemplo: `PaymentFormModal.tsx`, `CustomerListModal.tsx`

### Tipos

Arquivo: `[Nome].ts` (não .d.ts)
Interface: `I[Nome]` ou `[Nome]Props`
Exemplo: `ICustomer.ts`, `ButtonProps.ts`
```

---

## 📊 Resumo e Priorização

### Por Impacto

| Problema                  | Prioridade | Impacto    | Complexidade |
| ------------------------- | ---------- | ---------- | ------------ |
| 1. Rotas desprotegidas    | 🔴         | Muito Alto | Alta         |
| 2. Sem rota 404           | 🔴         | Médio      | Baixa        |
| 3. Arquivos .js           | 🔴         | Alto       | Média        |
| 4. Componentes duplicados | 🟠         | Alto       | Alta         |
| 5. Contexts duplicados    | 🟠         | Médio      | Média        |
| 6. Typos                  | 🟠         | Baixo      | Baixa        |
| 7. Rotas duplicadas       | 🟠         | Baixo      | Baixa        |
| 8. Sem documentação       | 🟡         | Médio      | Alta         |
| 9. Sem testes             | 🟡         | Alto       | Alta         |
| 10. Naming inconsistente  | 🟡         | Baixo      | Baixa        |

### Ordem de Execução Recomendada

```
Fase 1: SEGURANÇA (Crítico)
✅ 1. Rotas desprotegidas
✅ 2. Sem rota 404
✅ Testes de autenticação

Fase 2: TYPESCRIPT (Crítico)
✅ 3. Migrar arquivos .js
✅ Testes após migração

Fase 3: CONSOLIDAÇÃO (Importante)
✅ 4. Componentes duplicados
✅ 5. Contexts duplicados
✅ 6. Corrigir typos
✅ 7. Rotas duplicadas
✅ Testes após refatoração

Fase 4: QUALIDADE (Melhoria)
✅ 8. Documentação
✅ 9. Testes iniciais
✅ 10. Guia de estilo
```

---

## 🎯 Métricas de Sucesso

| Métrica           | Antes       | Meta Depois  |
| ----------------- | ----------- | ------------ |
| **Segurança**     |             |              |
| Rotas protegidas  | 2% (1/50)   | 100%         |
| Rota 404          | ❌ Não      | ✅ Sim       |
| **TypeScript**    |             |              |
| Arquivos .js/.jsx | 5+ arquivos | 0 arquivos   |
| Type coverage     | ~95%        | 100%         |
| **Componentes**   |             |              |
| Duplicações       | 8+ casos    | 0 casos      |
| Typos             | 6+ casos    | 0 casos      |
| **Documentação**  |             |              |
| Storybook         | ❌ Não      | ✅ Sim       |
| READMEs           | 1 arquivo   | 20+ arquivos |
| **Testes**        |             |              |
| Cobertura         | 0%          | 30%+         |
| Testes unitários  | 0           | 50+ testes   |

---

## 📞 Próximos Passos

1. **Revisar problemas** com time de desenvolvimento
2. **Priorizar** baseado em impacto e capacidade
3. **Designar responsáveis** para cada problema
4. **Criar tasks** no sistema de gestão
5. **Iniciar Fase 1** (Segurança) imediatamente
6. **Monitorar progresso** regularmente

---

[← Anterior: Componentes e UI](./03-componentes-ui.md) | [→ Próximo: Planos de Migração](./05-planos-migracao.md)
