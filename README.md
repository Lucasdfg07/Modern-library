# Modern Library — E-commerce MVP

Livraria online inspirada visual e estruturalmente no Mercado Livre. Implementada em **Ruby on Rails 8** seguindo a metodologia **AIOX** (Story-Driven Development).

## Escopo do MVP

- Navegação por **categorias** com hero e cards
- **Página de produto (PDP)** estilo Mercado Livre: galeria + info + buybox
- **Avaliações (reviews)** com nota 1–5, agregação, distribuição por estrela e formulário
- **Comentários (Q&A)** estilo "Perguntas e respostas"
- **Carrinho** persistido por sessão (sem login)
- **Busca** textual por título e autor

❌ **Fora de escopo (não inclui):** login, checkout, pagamento, painel admin.

## Stack

| Camada | Tecnologia |
|--------|-----------|
| Runtime | Ruby 3.3+ (testado em 4.0.5) |
| Framework | Rails 8.1 |
| Banco | SQLite |
| CSS | Tailwind v4 (`@theme` tokens ML) |
| JS | Importmaps + Stimulus + Turbo |

## Como rodar

```bash
bundle install
bin/rails db:setup        # migrate + seed (6 categorias, 29 produtos, ~88 reviews, ~58 perguntas)
bin/rails server          # http://localhost:3000
```

Se Ruby não estiver no PATH:

```bash
export PATH="/opt/homebrew/opt/ruby/bin:/opt/homebrew/lib/ruby/gems/4.0.0/bin:$PATH"
```

## Estrutura AIOX

```
docs/
├── prd/prd.md                          # PRD (PM)
├── architecture/architecture.md        # Arquitetura (Architect)
├── stories/1.1 → 1.7                   # Stories do épico (SM)
├── qa/results/po-validation-epic-1.md  # Validação PO
└── qa/gates/epic-1-gate.md             # Quality gate (QA)
```

## Histórico do épico

| Story | Status | Descrição |
|------|--------|-----------|
| 1.1 | Done | Bootstrap Rails + Tailwind + layout ML |
| 1.2 | Done | Domínio Category + Product + seeds |
| 1.3 | Done | Catálogo: home, categoria, busca |
| 1.4 | Done | PDP em 3 colunas (galeria/info/buybox) |
| 1.5 | Done | Avaliações + agregação + distribuição |
| 1.6 | Done | Comentários (Q&A) |
| 1.7 | Done | Carrinho de sessão (add/update/remove + resumo) |

## Próximos épicos (sugestões)

- Autenticação (login social, conta de usuário)
- Checkout (endereço, pagamento Stripe/Pagar.me)
- Painel administrativo (CRUD de catálogo)
- Wishlist e recomendações personalizadas
