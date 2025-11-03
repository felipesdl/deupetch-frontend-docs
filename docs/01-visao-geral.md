---
id: 01-visao-geral
slug: /visao-geral
title: 1. Visão Geral do Projeto
---

# 📊 1. Visão Geral do Projeto

> **Análise Completa do Sistema FrontEnd - Deupetch/FrontEnd**
>
> **Branch**: production | **Data**: Novembro 2025 | **Status**: ✅ Análise Completa

---

## ⚡ INÍCIO RÁPIDO

### 🔴 3 Problemas Mais Críticos

1. **98% das rotas desprotegidas** → Qualquer um pode acessar qualquer página
2. **5+ arquivos JavaScript** → Perda de type safety em projeto TypeScript
3. **8+ componentes duplicados** → Confusão e manutenção difícil

### ✅ 3 Ações Imediatas

1. **Implementar ProtectedRoute** - Ver [Documento 4 - Problemas](./04-problemas-solucoes.md)
2. **Adicionar rota 404** - Ver [Documento 4 - Problemas](./04-problemas-solucoes.md)
3. **Migrar arquivos .js para .ts** - Ver [Documento 5 - Planos](./05-planos-migracao.md)

---

## 📈 Métricas do Projeto

### Tamanho do Código

| Categoria               | Quantidade            |
| ----------------------- | --------------------- |
| **Arquivos TypeScript** | 500+ arquivos         |
| **Linhas de Código**    | ~100.000+ linhas      |
| **Tipagens**            | 80+ arquivos de tipos |
| **Componentes Totais**  | 65+ componentes       |
| **Páginas**             | 30+ páginas           |
| **Rotas**               | 50+ rotas             |
| **Serviços API**        | 60+ serviços          |
| **Contexts**            | 22 providers          |
| **Hooks Customizados**  | 6 hooks               |

### Distribuição por Tipo

```
📦 Tipagens (@types/)           : 80+ arquivos
🎨 Design System (ds-deupetch/) : 30+ componentes
🧩 Componentes Domínio          : 35+ componentes
📄 Páginas                      : 30+ páginas
🗺️ Rotas                        : 50+ rotas
🔄 Contexts                     : 22 providers
🔌 Serviços                     : 60+ serviços
🪝 Hooks                        : 6 hooks
```

### Análise TanStack Query

| Métrica                          | Quantidade | Percentual   |
| -------------------------------- | ---------- | ------------ |
| **Total arquivos .tsx em pages** | 220        | 100%         |
| **Arquivos com chamadas API**    | 129        | 58.6%        |
| **Usando TanStack Query**        | 17         | 13.2%        |
| **SEM TanStack Query**           | 118        | **91.5%** ⚠️ |
| **Chamadas API não otimizadas**  | ~465       | -            |

---

## 🛠️ Stack Tecnológico

### Core

- **Framework**: React 18+
- **Linguagem**: TypeScript
- **Bundler**: Vite
- **Routing**: React Router v6

### Estado e Data Fetching

- **Estado Global**: Redux Toolkit
- **Context API**: 22 contexts customizados
- **Data Fetching**: React Query + Axios
- **Cache**: React Query cache layer

### UI e Componentes

- **Design System**: Ant Design 5.x
- **DS Customizado**: ds-deupetch (30+ componentes)
- **Estilização**: SCSS/SASS Modules
- **Ícones**: Ant Design Icons

### APIs e Integrações

- **HTTP Client**: Axios
- **APIs Separadas**: 4 instâncias (main, nfe, chat, notification)
- **Integrações**:
  - SEFAZ (Notas Fiscais)
  - WhatsApp Business API
  - Firebase Cloud Messaging (Push Notifications)
  - ViaCEP
  - TEF/POS (Pagamentos)

---

## 🏗️ Arquitetura Geral

### Estrutura de Pastas

```
src/
├── @types/              # 80+ tipagens TypeScript
├── assets/              # Ícones e SVGs
├── components/          # 35+ componentes de domínio
├── ds-deupetch/         # 30+ componentes Design System
├── contexts/            # 22 providers
├── hooks/               # 6 hooks customizados
├── pages/               # 30+ páginas
├── routes/              # Configuração de rotas
├── services/            # 60+ serviços API
│   ├── api-main/        # Backend principal
│   ├── api-nfe/         # Notas fiscais
│   ├── api-chat/        # WhatsApp
│   └── api-notification/# Push notifications
├── shared/              # Utilitários compartilhados
├── store/               # Redux store
└── styles/              # Estilos globais
```

### Padrões de Arquitetura

✅ **Pontos Fortes**:

- Separação clara entre DS e componentes de domínio
- Serviços organizados por API
- Contexts isolados por domínio
- TypeScript em 95%+ do código

⚠️ **Pontos de Atenção**:

- Múltiplas versões do mesmo componente
- Contexts duplicados (Sale)
- Rotas sem proteção de autenticação
- Arquivos .js em projeto TypeScript

---

## 🎨 Domínios do Sistema

O sistema cobre múltiplos domínios de negócio:

### 1. 🏪 PetShop Core

- Cadastro de clientes e pets
- Agendamentos (banho, tosa, etc)
- Vendas (PDV)
- Estoque de produtos

### 2. 🏥 Veterinário

- Prontuário eletrônico
- Atendimentos e anamnese
- Receitas e atestados
- Internação e medicação
- Solicitação de exames

### 3. 💰 Financeiro

- Caixa (abertura, fechamento, sangria)
- Contas a pagar/receber
- Plano de contas
- Centro de custos

### 4. 🧾 Fiscal

- Emissão NF-e, NFC-e, NFS-e
- Importação de XML
- Regras de tributação
- Integração SEFAZ

### 5. 📦 Estoque

- Controle de estoque
- Movimentações
- Curva ABC
- Sugestão de compras

### 6. 💬 Comunicação

- WhatsApp Business integrado
- Chat em tempo real
- Templates de mensagens
- Gatilhos automáticos

### 7. 📊 Análise

- Dashboard com gráficos
- Relatórios de vendas
- Relatórios financeiros
- Análise veterinária

---

## 📖 Guias de Leitura por Perfil

### 👨‍💼 Tech Lead / Gerente

**Leia nesta ordem:**

1. Esta **Visão Geral** (10 min)
2. [Problemas Identificados](./04-problemas-solucoes.md) (20 min)
3. [Planos de Ação](./05-planos-migracao.md) (30 min)

**Foco**: Priorizar ações e alocar recursos

---

### 👨‍💻 Desenvolvedor Frontend

**Leia nesta ordem:**

1. Esta **Visão Geral** (10 min)
2. [Arquitetura e Rotas](./02-arquitetura-rotas.md) (20 min)
3. [Componentes e UI](./03-componentes-ui.md) (15 min)
4. [Problemas](./04-problemas-solucoes.md) (20 min)

**Foco**: Entender arquitetura e implementar correções

---

### 👨‍💻 Desenvolvedor Backend/Auth

**Leia nesta ordem:**

1. Esta **Visão Geral** (10 min)
2. [Arquitetura e Rotas - Seção Segurança](./02-arquitetura-rotas.md) (15 min)
3. [Fase 1 do Plano de Ação](./05-planos-migracao.md) (20 min)

**Foco**: Implementar ProtectedRoute e refresh token

---

### 🎨 Designer / UX

**Leia nesta ordem:**

1. Esta **Visão Geral** (10 min)
2. [Componentes e UI](./03-componentes-ui.md) (30 min)

**Foco**: Entender componentes disponíveis e criar designs consistentes

---

### 🧪 QA / Tester

**Leia nesta ordem:**

1. Esta **Visão Geral** (10 min)
2. [Arquitetura e Rotas](./02-arquitetura-rotas.md) (15 min)
3. [Problemas](./04-problemas-solucoes.md) (20 min)
4. [Planos - Testes](./05-planos-migracao.md) (15 min)

**Foco**: Criar plano de testes baseado nos problemas

---

## 🎯 Roteiros por Objetivo

### Objetivo: Entender a Estrutura Atual

```

```

1. Visão Geral (este documento) → Contexto e stack
2. Arquitetura e Rotas → Estrutura de navegação
3. Componentes e UI → Árvore de componentes

```

---

### Objetivo: Implementar Correções de Segurança

```

1. Problemas - Seção Críticos → Entender problema
2. Arquitetura - Solução Recomendada → Ver exemplo de código
3. Planos - Fase 1 → Passo a passo detalhado

```

---

### Objetivo: Refatorar Componentes Duplicados

```

1. Componentes e UI → Ver componentes mapeados
2. Problemas - Problema #4 → Entender duplicações
3. Planos - Fase 3 → Como consolidar

```

---

### Objetivo: Migrar para TanStack Query

```

1. Visão Geral - Métricas TanStack → Entender escopo
2. Planos - Plano TanStack Query → Estratégia completa
3. Planos - Exemplos de Migração → Código prático

```

```

**Tempo**: ~45min

---

### Objetivo: Implementar Correções de Segurança

```
1. Problemas - Seção Críticos → Entender problema
2. Arquitetura - Solução Recomendada → Ver exemplo de código
3. Planos - Fase 1 → Passo a passo detalhado
```

**Tempo**: ~30min (leitura) + 20h (implementação)

---

### Objetivo: Refatorar Componentes Duplicados

```
1. Componentes e UI → Ver componentes mapeados
2. Problemas - Problema #4 → Entender duplicações
3. Planos - Fase 3 → Como consolidar
```

**Tempo**: ~30min (leitura) + 27h (implementação)

---

### Objetivo: Migrar para TanStack Query

```
1. Visão Geral - Métricas TanStack → Entender escopo
2. Planos - Plano TanStack Query → Estratégia completa
3. Planos - Exemplos de Migração → Código prático
```

---

## 🔥 Ação Imediata

### Se você tem pouco tempo:

- ✅ Leia esta **Visão Geral** completa
- ✅ Revise os [3 Problemas Críticos](./04-problemas-solucoes.md#-críticos-segurança-e-estabilidade)

### Se você quer se aprofundar:

- ✅ Leia esta **Visão Geral**
- ✅ Leia [Problemas Identificados](./04-problemas-solucoes.md) completo
- ✅ Revise [Fase 1 do Plano](./05-planos-migracao.md#-fase-1-segurança)

### Se você quer entender tudo:

- ✅ Leia todos os documentos principais:
  - Esta **Visão Geral**
  - [Arquitetura e Rotas](./02-arquitetura-rotas.md)
  - [Problemas](./04-problemas-solucoes.md)
  - [Planos](./05-planos-migracao.md)

### Se você quer começar a implementar:

- ✅ Leia toda a documentação
- ✅ Comece a implementar [Fase 1, Tarefa 1.1](./05-planos-migracao.md#11-criar-hook-useauth)

---

## 📊 Resumo dos Problemas Críticos

### 🔴 Segurança (Urgente)

1. **Rotas Desprotegidas** (98% sem autenticação)

   - Impacto: Usuário não autenticado acessa dados sensíveis
   - Solução: Implementar `<ProtectedRoute>`

2. **Sem Rota 404**

   - Impacto: UX ruim, usuário não sabe se rota existe
   - Solução: Criar `<NotFoundPage>`

3. **Sem Refresh Token**
   - Impacto: Usuário deslogado sem aviso
   - Solução: Interceptor Axios para refresh

### 🟠 Manutenibilidade (Importante)

4. **Arquivos JavaScript** (5+ arquivos .js/.jsx)

   - Impacto: Perda de type safety
   - Solução: Migrar para TypeScript

5. **Componentes Duplicados** (8+ casos)

   - Exemplos: DPInputDate (1/2/3), DPFilters (1/2)
   - Impacto: Confusão, código duplicado
   - Solução: Consolidar em versão única

6. **Typos em Arquivos** (6+ casos)
   - Exemplos: TashButton → TrashButton
   - Impacto: Dificulta busca e manutenção
   - Solução: Renomear com cuidado

### 🟡 Qualidade (Melhorias)

7. **Sem Documentação** (0 Storybook)

   - Impacto: Difícil entender componentes
   - Solução: Implementar Storybook

8. **Sem Testes** (0% cobertura)

   - Impacto: Medo de refatorar, bugs em produção
   - Solução: Vitest + React Testing Library

9. **TanStack Query** (91.5% não usa)
   - Impacto: Código repetitivo, sem cache
   - Solução: Migração gradual

---

## 📋 Prioridades de Execução

### Ordem Recomendada

| Fase                     | Prioridade |
| ------------------------ | ---------- |
| **Fase 1**: Segurança    | 🔴 Crítica |
| **Fase 2**: TypeScript   | 🔴 Crítica |
| **Fase 3**: Consolidação | 🟠 Alta    |
| **Fase 4**: Documentação | 🟡 Média   |
| **Migração TanStack**    | 🟡 Média   |

### ROI Esperado

- ⬆️ **+80% segurança** (rotas protegidas)
- ⬆️ **+100% type safety** (zero .js)
- ⬇️ **-50% duplicações** (código limpo)
- ⬆️ **+30% velocidade onboarding** (documentação)
- ⬆️ **+30% cobertura testes** (qualidade)
- ⬇️ **-60% código boilerplate** (TanStack Query)
- ⬇️ **-50% chamadas API duplicadas** (cache automático)

---

## 💡 Como Usar Esta Documentação

### Para Visão Rápida

1. Leia esta **Visão Geral**
2. Revise [Problemas Identificados](./04-problemas-solucoes.md)
3. Veja [Planos de Ação](./05-planos-migracao.md)

### Para Implementação

1. Comece por [Arquitetura e Rotas](./02-arquitetura-rotas.md) (entender fluxo)
2. Revise [Problemas](./04-problemas-solucoes.md) (priorizar correções)
3. Execute [Planos de Ação](./05-planos-migracao.md)

### Para Desenvolvimento de Features

1. Consulte [Componentes e UI](./03-componentes-ui.md) (componentes reutilizáveis)
2. Veja [Arquitetura](./02-arquitetura-rotas.md) (rotas e navegação)
3. Use [Planos - TanStack Query](./05-planos-migracao.md) (padrões de API)

---

## 🎯 Conclusão

### ✅ O Sistema É:

- Funcional e completo
- Bem arquitetado (separação de concerns)
- TypeScript-first (95%)
- Componentizado

### ⚠️ Mas Precisa de:

- **Segurança** (rotas protegidas)
- **Limpeza** (remover duplicações)
- **Padronização** (TanStack Query)
- **Documentação** (Storybook)
- **Testes** (cobertura mínima)

### 🚀 Próximos Passos:

1. ✅ Revisar esta documentação com time
2. ✅ Priorizar problemas críticos
3. ✅ Executar Fase 1 (Segurança)
4. ✅ Seguir plano de ação completo

---

## 📚 Índice da Documentação

### [1. Visão Geral](./01-visao-geral.md) ← Você está aqui

- Introdução e contexto
- Métricas do projeto
- Stack tecnológico
- Guias de leitura
- Ação imediata

### [2. Arquitetura e Rotas](./02-arquitetura-rotas.md)

- 50+ rotas mapeadas
- Layers de navegação (0-3)
- Providers e contexts
- Problemas de segurança
- Solução ProtectedRoute

### [3. Componentes e UI](./03-componentes-ui.md)

- Árvore completa de navegação
- Rotas → Tabs → Modais
- 6 páginas mapeadas em detalhes
- 25 tabs, 45+ modais
- Padrões identificados

### [4. Problemas e Soluções](./04-problemas-solucoes.md)

- 10 problemas detalhados
- Exemplos de código
- Soluções práticas
- Estimativas
- Matriz de priorização

### [5. Planos de Migração](./05-planos-migracao.md)

- 4 Fases (Segurança, TypeScript, Consolidação, Qualidade)
- Plano TanStack Query
- Tarefas detalhadas
- Exemplos de código
- Cronogramas e métricas

---

## 🆘 Perguntas Frequentes

### "Por onde começo?"

→ Leia esta Visão Geral, depois [Problemas](./04-problemas-solucoes.md)

### "Qual o problema mais urgente?"

→ Rotas desprotegidas. Ver [Problema #1](./04-problemas-solucoes.md#1--rotas-desprotegidas)

### "Posso implementar fora de ordem?"

→ Recomendamos seguir a ordem das fases por dependências

### "Preciso ler tudo?"

→ Não. Use os [Guias de Leitura por Perfil](#-guias-de-leitura-por-perfil)

### "Como contribuo com melhorias na análise?"

→ Abra issue ou PR no repositório sugerindo mudanças

---

## 📞 Próximos Passos Recomendados

1. **Hoje**:

   - [ ] Ler esta Visão Geral completa
   - [ ] Compartilhar documentação com time
   - [ ] Agendar reunião de alinhamento

2. **Esta Semana**:

   - [ ] Time revisar documentação completa
   - [ ] Priorizar problemas em reunião
   - [ ] Definir responsáveis por fase
   - [ ] Iniciar Fase 1 (Segurança)

3. **Próximas 2 Semanas**:

   - [ ] Implementar ProtectedRoute
   - [ ] Adicionar rota 404
   - [ ] Implementar refresh token
   - [ ] Testar fluxo de autenticação

4. **Próximos 3 Meses**:
   - [ ] Concluir Fases 1-4
   - [ ] Iniciar migração TanStack Query
   - [ ] Daily standups
   - [ ] Revisões das fases

---

**Boa sorte com as implementações! 🚀**

[→ Próximo: Arquitetura e Rotas](./02-arquitetura-rotas.md)
