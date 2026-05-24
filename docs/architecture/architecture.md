# Architecture — Modern Library MVP

**Owner:** @architect (Aria)
**Status:** Approved
**Date:** 2026-05-24
**Source PRD:** `docs/prd/prd.md`

---

## 1. Stack

| Camada | Tecnologia | Versão | Justificativa |
|--------|-----------|--------|---------------|
| Runtime | Ruby | 3.3+ | LTS, compatível com Rails 8 |
| Framework | Rails | 8.0.x | Defaults modernos (Solid Cache/Queue/Cable, importmaps, Propshaft) |
| Banco de Dados | SQLite | 3.x | Rails 8 está production-ready com SQLite; MVP local |
| Asset Pipeline | Propshaft | builtin | Padrão Rails 8 |
| JS | ImportMaps + Stimulus + Turbo | builtin | Sem build step, Hotwire |
| CSS | Tailwind CSS | via `tailwindcss-rails` | Velocidade + design system |
| Componentização | Partials + helpers | builtin | ViewComponent é overkill p/ MVP |
| Servidor | Puma | builtin | — |

## 2. Modelo de Domínio

```
Category (1) ──< (N) Product (1) ──< (N) Review
                          │
                          └──< (N) Comment

Cart (session-based) (1) ──< (N) LineItem >── (1) Product
```

### 2.1 Tabelas

#### `categories`
| Coluna | Tipo | Notas |
|--------|------|-------|
| id | bigint PK | — |
| name | string | unique |
| slug | string | unique, indexed |
| description | text | nullable |
| position | integer | ordering |
| created_at / updated_at | datetime | — |

#### `products`
| Coluna | Tipo | Notas |
|--------|------|-------|
| id | bigint PK | — |
| category_id | bigint FK | indexed |
| title | string | not null |
| author | string | not null |
| publisher | string | nullable |
| description | text | — |
| isbn | string | nullable |
| pages | integer | nullable |
| price_cents | integer | not null (Money pattern) |
| original_price_cents | integer | nullable (for promo strikethrough) |
| installments | integer | default 12 |
| stock | integer | default 50 |
| free_shipping | boolean | default true |
| cover_url | string | external image URL |
| slug | string | unique, indexed |
| created_at / updated_at | datetime | — |

#### `reviews`
| Coluna | Tipo | Notas |
|--------|------|-------|
| id | bigint PK | — |
| product_id | bigint FK | indexed |
| nickname | string | not null |
| rating | integer | 1..5 |
| title | string | nullable |
| body | text | — |
| created_at / updated_at | datetime | — |

#### `comments`
| Coluna | Tipo | Notas |
|--------|------|-------|
| id | bigint PK | — |
| product_id | bigint FK | indexed |
| nickname | string | not null |
| body | text | not null |
| created_at / updated_at | datetime | — |

#### `carts`
| Coluna | Tipo | Notas |
|--------|------|-------|
| id | bigint PK | — |
| session_token | string | unique, indexed |
| created_at / updated_at | datetime | — |

#### `line_items`
| Coluna | Tipo | Notas |
|--------|------|-------|
| id | bigint PK | — |
| cart_id | bigint FK | indexed |
| product_id | bigint FK | indexed |
| quantity | integer | default 1, > 0 |
| created_at / updated_at | datetime | — |
| _index_ | unique(cart_id, product_id) | dedupe |

## 3. Rotas (RESTful)

```ruby
root "home#index"

resources :categories, only: %i[index show], param: :slug
resources :products,   only: %i[index show], param: :slug do
  resources :reviews,  only: %i[create]
  resources :comments, only: %i[create]
end

resource :cart, only: %i[show] do
  post   "items",                  to: "carts#add_item",    as: :add_item
  patch  "items/:line_item_id",    to: "carts#update_item", as: :update_item
  delete "items/:line_item_id",    to: "carts#remove_item", as: :remove_item
end

get "search", to: "products#index"
```

## 4. Padrões e Decisões

### ADR-001 — Cart por sessão, não por usuário
Sem login no MVP, cart usa `session[:cart_token]` (UUID gerado no primeiro acesso). Persistência em `carts.session_token`. Trade-off: cart é perdido se sessão expira ou cookies limpos — aceitável para MVP.

### ADR-002 — Preços em cents (Money pattern)
Evita float arithmetic em decimais monetários. Helper `format_price(cents)` retorna `R$ XX,YY`. Sem `money-rails` gem para manter dependências mínimas.

### ADR-003 — Imagens externas (cover_url)
MVP usa URLs públicas (Open Library covers, Unsplash). Active Storage fica out-of-scope para evitar boilerplate de upload.

### ADR-004 — Visual ML-style via design tokens em Tailwind
Configurar `tailwind.config.js` com tokens:
- `colors.ml.yellow` = `#FFE600`
- `colors.ml.blue`   = `#3483FA`
- `colors.ml.text`   = `#333333`
- `colors.ml.muted`  = `#999999`
- `colors.ml.bg`     = `#EBEBEB`

Layout patterns:
- Header amarelo full-width com search central
- Top nav secundário (categorias)
- Cards de produto: shadow-sm hover:shadow-md, border-radius 6px
- Tipografia: Proxima Nova / system-ui fallback

### ADR-005 — Reviews/Comments anônimos
Apenas `nickname` digitado no form. Sem moderação no MVP. Validações: nickname presente (max 40 chars), body presente (max 1000 chars), rating 1..5 para review.

### ADR-006 — Sem ViewComponent
Partials Rails são suficientes. Helpers para star ratings, price formatting, badge.

## 5. Estrutura de Diretórios (alvo)

```
app/
├── controllers/
│   ├── application_controller.rb
│   ├── home_controller.rb
│   ├── categories_controller.rb
│   ├── products_controller.rb
│   ├── reviews_controller.rb
│   ├── comments_controller.rb
│   └── carts_controller.rb
├── helpers/
│   ├── application_helper.rb       # format_price, render_stars
│   └── cart_helper.rb              # cart_count
├── models/
│   ├── category.rb
│   ├── product.rb
│   ├── review.rb
│   ├── comment.rb
│   ├── cart.rb
│   └── line_item.rb
├── views/
│   ├── layouts/application.html.erb
│   ├── shared/_header.html.erb
│   ├── shared/_footer.html.erb
│   ├── shared/_product_card.html.erb
│   ├── shared/_stars.html.erb
│   ├── home/index.html.erb
│   ├── categories/{index,show}.html.erb
│   ├── products/{index,show}.html.erb
│   ├── reviews/_form.html.erb
│   ├── comments/_form.html.erb
│   └── carts/show.html.erb
└── javascript/
    └── controllers/
        ├── application.js
        └── cart_controller.js
db/
├── migrate/...
└── seeds.rb                         # 6 categorias, 30+ produtos curados
config/
├── routes.rb
└── tailwind.config.js
```

## 6. Segurança & Privacidade

- CSRF: habilitado (default Rails).
- Strong Params: enforcement em todos controllers (`*_params`).
- XSS: views via `.erb` com escaping automático; `raw`/`html_safe` apenas em helpers controlados (stars).
- Sem PII: nicknames são pseudônimos, não exigem consentimento LGPD.

## 7. Performance

- Eager loading: `products.includes(:category)` em listagens, `product.includes(reviews: [], comments: [])` na PDP.
- DB indexes: `slug`, `category_id`, `(cart_id, product_id) unique`.
- Cache fragment em `_product_card` (futuro, fora do MVP).

## 8. Testes (alvo MVP)

| Tipo | Cobertura mínima |
|------|------------------|
| Model specs | Category, Product, Review, Comment, Cart, LineItem (validations + scopes) |
| Request specs | home#index, products#show, reviews#create, carts#add_item |
| Smoke E2E (system test, 1 cenário) | home → categoria → PDP → +cart → cart |

Stack: `minitest` (default Rails 8) — sem rspec para evitar deps adicionais.

## 9. Estados e Fluxos

### Cart fluxo
1. Usuário entra no site → cookie inexistente → na primeira ação que toque `current_cart`, gera `session[:cart_token] = SecureRandom.uuid` e cria `Cart`.
2. POST `/cart/items` com `product_id` + `quantity` → cria ou incrementa `LineItem`.
3. Header lê `current_cart.line_items.sum(:quantity)` para badge.
4. `PATCH /cart/items/:id` muda quantidade; quantidade 0 ou DELETE remove.

## 10. Aprovações

- [x] @architect — design aprovado
- [x] @data-engineer — schema validado
- [x] @qa — testabilidade ok
