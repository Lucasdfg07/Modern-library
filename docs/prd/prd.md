# PRD — Modern Library (E-commerce MVP)

**Owner:** @pm (Morgan)
**Status:** Approved
**Date:** 2026-05-24
**Constitution gates:** Article III (Story-Driven), Article IV (No Invention), Article V (Quality First)

---

## 1. Visão de Produto

Modern Library é uma livraria online (e-commerce) inspirada em UX/visual no Mercado Livre. O MVP entrega a jornada de **descoberta → consideração → carrinho**, sem autenticação e sem checkout. O objetivo é validar a navegação por categorias, a percepção de valor por produto (com social proof via avaliações e comentários) e a fricção do fluxo até o carrinho.

## 2. Problema e Oportunidade

Catálogos de livrarias online tradicionais sofrem com:
- Listagens densas, sem hierarquia visual de categorias.
- Páginas de produto rasas, sem avaliações nem discussão entre compradores.
- Carrinho como bloqueio cognitivo (exige login para visualizar).

Oportunidade: replicar padrões de UX consolidados do Mercado Livre (header amarelo, search proeminente, cards com preço/parcelamento/frete, página de produto com galeria + reviews + perguntas) num domínio de livros.

## 3. Personas

| Persona | Necessidade primária |
|---------|---------------------|
| **Visitante curioso** | Navegar categorias e produtos sem barreiras |
| **Comprador comparador** | Ler avaliações e comentários antes de adicionar ao carrinho |
| **Comprador decidido** | Pular direto ao produto desejado e adicionar ao carrinho |

## 4. Escopo do MVP

### 4.1 In-scope (MUST)

- **FR-1** Home pública com banners/categorias em destaque e grid de produtos.
- **FR-2** Navegação por categorias (browse por slug).
- **FR-3** Página de produto com galeria, descrição, preço, estoque, vendedor (mock), avaliações agregadas, comentários e CTA "Adicionar ao carrinho".
- **FR-4** Sistema de **avaliações** (rating 1–5 + título + corpo). Anônimo (usa apenas nickname digitado).
- **FR-5** Sistema de **comentários** (perguntas/respostas estilo ML, formato plano sem replies aninhados no MVP).
- **FR-6** **Carrinho** baseado em sessão (sem usuário), com adicionar/remover/atualizar quantidade e badge no header.
- **FR-7** Busca textual simples em produtos por título/autor.

### 4.2 Out-of-scope (NOT in MVP)

- ❌ Login / registro / contas de usuário
- ❌ Checkout, pagamento, frete
- ❌ Painel administrativo (admin gerencia via seeds + console)
- ❌ Wishlist, lista de desejos
- ❌ Cupons, descontos, recomendações personalizadas
- ❌ Replies/threads em comentários

### 4.3 Non-functional Requirements (NFR)

- **NFR-1** Visual fiel à linguagem do Mercado Livre (header amarelo `#FFE600`, tipografia sans, cards arredondados, micro-interações sutis).
- **NFR-2** Responsivo (mobile-first em listagens; layout desktop polido na PDP).
- **NFR-3** Carregamento da home < 1.5s em ambiente local com 50 produtos.
- **NFR-4** Sem JavaScript pesado — usar Hotwire (Turbo + Stimulus) onde necessário.
- **NFR-5** Acessibilidade básica: contraste WCAG AA, labels em forms, alt em imagens.

## 5. Constraints (CON)

- **CON-1** Stack: **Ruby on Rails 8.x + Ruby 3.3+**.
- **CON-2** Banco: **SQLite** (suficiente para MVP local).
- **CON-3** Frontend: **Tailwind CSS** + **Hotwire** + **ImportMaps** (defaults do Rails 8).
- **CON-4** Sem dependências de serviços externos (sem APIs pagas, sem CDN obrigatória).
- **CON-5** Seeds determinísticos para popular catálogo com livros reais (capas, autores).

## 6. Métricas de Sucesso do MVP

| Métrica | Alvo |
|--------|------|
| Páginas-chave funcionais | Home, Categoria, PDP, Carrinho |
| Categorias seedadas | ≥ 5 |
| Produtos seedados | ≥ 24 |
| Avaliações por produto seedado | ≥ 3 |
| Comentários por produto seedado | ≥ 2 |
| Smoke test end-to-end | Passa: home → categoria → PDP → +carrinho → ver carrinho |
| Lighthouse Performance (desktop) | ≥ 85 |

## 7. Roadmap de Stories (épico)

Detalhamento em `docs/stories/`.

| # | Story | Owner default |
|---|-------|--------------|
| 1.1 | Bootstrap Rails 8 + Tailwind + estrutura base + layout ML-style | @dev |
| 1.2 | Domínio: Category + Product + seeds | @dev |
| 1.3 | Catálogo: home + listagem por categoria + busca | @dev |
| 1.4 | Página de Produto (PDP) com galeria, info, vendedor mock | @dev |
| 1.5 | Avaliações (Review) com agregação de média/estrelas | @dev |
| 1.6 | Comentários (Comment) na PDP | @dev |
| 1.7 | Carrinho de sessão (Cart + LineItems) + drawer / página | @dev |

## 8. Riscos e Mitigação

| Risco | Impacto | Mitigação |
|------|--------|----------|
| Visual genérico | Alto (NFR-1) | Story 1.1 dedica esforço ao header/typography/tokens ML-like |
| Carrinho de sessão perde itens | Médio | Persistir cart em `Cart` table com `session_token` |
| Seeds fracos quebram percepção | Médio | Catálogo curado: livros reais, capas via URLs públicas |

## 9. Aprovações

- [x] @pm — escopo MVP aprovado
- [x] @architect — viabilidade técnica confirmada (ver `architecture.md`)
- [x] @po — pronto para shard em stories
