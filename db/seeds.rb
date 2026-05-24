# Modern Library — Seeds determinísticos
# Reseta dados existentes e popula catálogo curado.

puts "Seeding categories..."

CATEGORIES = [
  { name: "Literatura Brasileira", slug: "literatura-brasileira", position: 1,
    description: "Clássicos e contemporâneos da literatura nacional." },
  { name: "Ficção",                slug: "ficcao",                position: 2,
    description: "Romances, contos e novelas de todo o mundo." },
  { name: "Negócios",              slug: "negocios",              position: 3,
    description: "Estratégia, liderança, empreendedorismo." },
  { name: "Tecnologia",            slug: "tecnologia",            position: 4,
    description: "Programação, dados, sistemas e cultura tech." },
  { name: "Filosofia",             slug: "filosofia",             position: 5,
    description: "Reflexões sobre o pensamento humano." },
  { name: "Infantil",              slug: "infantil",              position: 6,
    description: "Histórias para encantar crianças de todas as idades." }
].freeze

CATEGORIES.each do |attrs|
  Category.find_or_create_by!(slug: attrs[:slug]) { |c| c.assign_attributes(attrs) }
end

cat = ->(slug) { Category.find_by!(slug: slug) }

def cover(isbn)
  return nil if isbn.blank?
  "https://covers.openlibrary.org/b/isbn/#{isbn}-L.jpg"
end

puts "Seeding products..."

PRODUCTS = [
  { cat: "literatura-brasileira", title: "Dom Casmurro", author: "Machado de Assis",
    publisher: "Penguin-Companhia", isbn: "9788563560452", pages: 256,
    price_cents: 4990, original_price_cents: 6990,
    description: "O ciúme de Bentinho sobre Capitu — um dos grandes romances do realismo brasileiro." },
  { cat: "literatura-brasileira", title: "Grande Sertão: Veredas", author: "João Guimarães Rosa",
    publisher: "Nova Fronteira", isbn: "9788520937969", pages: 624,
    price_cents: 8990, original_price_cents: 10990,
    description: "A epopeia de Riobaldo nos sertões de Minas Gerais." },
  { cat: "literatura-brasileira", title: "Vidas Secas", author: "Graciliano Ramos",
    publisher: "Record", isbn: "9788501089540", pages: 176,
    price_cents: 3990, original_price_cents: nil,
    description: "Fabiano, Sinhá Vitória e seus dois filhos em busca de sobrevivência no sertão." },
  { cat: "literatura-brasileira", title: "Capitães da Areia", author: "Jorge Amado",
    publisher: "Companhia das Letras", isbn: "9788535914092", pages: 280,
    price_cents: 4490, original_price_cents: nil,
    description: "Um bando de meninos abandonados nas ruas de Salvador." },
  { cat: "literatura-brasileira", title: "A Hora da Estrela", author: "Clarice Lispector",
    publisher: "Rocco", isbn: "9788532530004", pages: 96,
    price_cents: 3490, original_price_cents: 4490,
    description: "A história de Macabéa, narrada por Rodrigo S.M." },

  { cat: "ficcao", title: "1984", author: "George Orwell",
    publisher: "Companhia das Letras", isbn: "9788535914849", pages: 416,
    price_cents: 4990, original_price_cents: 5990,
    description: "Distopia atemporal sobre vigilância, totalitarismo e linguagem." },
  { cat: "ficcao", title: "O Senhor dos Anéis: A Sociedade do Anel", author: "J. R. R. Tolkien",
    publisher: "HarperCollins", isbn: "9788595084759", pages: 576,
    price_cents: 6490, original_price_cents: 7990,
    description: "Frodo recebe o Um Anel e parte para destruí-lo." },
  { cat: "ficcao", title: "Cem Anos de Solidão", author: "Gabriel García Márquez",
    publisher: "Record", isbn: "9788501068231", pages: 448,
    price_cents: 5490, original_price_cents: nil,
    description: "A saga da família Buendía em Macondo." },
  { cat: "ficcao", title: "O Pequeno Príncipe", author: "Antoine de Saint-Exupéry",
    publisher: "Agir", isbn: "9788522008766", pages: 96,
    price_cents: 2990, original_price_cents: 3990,
    description: "Um clássico atemporal sobre amizade, amor e o essencial." },
  { cat: "ficcao", title: "Crime e Castigo", author: "Fiódor Dostoiévski",
    publisher: "Editora 34", isbn: "9788573261707", pages: 600,
    price_cents: 6990, original_price_cents: nil,
    description: "Raskólnikov, o crime, a culpa e a redenção." },

  { cat: "negocios", title: "Trabalhe 4 Horas por Semana", author: "Timothy Ferriss",
    publisher: "Planeta", isbn: "9788576657057", pages: 392,
    price_cents: 4990, original_price_cents: 5990,
    description: "Como construir uma vida com mais liberdade e menos horas de trabalho." },
  { cat: "negocios", title: "Do Mil ao Milhão", author: "Thiago Nigro",
    publisher: "HarperCollins", isbn: "9788595084421", pages: 192,
    price_cents: 3490, original_price_cents: 4490,
    description: "Lições do Primo Rico sobre investimentos e mentalidade." },
  { cat: "negocios", title: "Pai Rico, Pai Pobre", author: "Robert T. Kiyosaki",
    publisher: "Alta Books", isbn: "9788550801483", pages: 336,
    price_cents: 4790, original_price_cents: nil,
    description: "O que os ricos ensinam a seus filhos sobre dinheiro." },
  { cat: "negocios", title: "Startup Enxuta", author: "Eric Ries",
    publisher: "Lua de Papel", isbn: "9788544100660", pages: 320,
    price_cents: 5990, original_price_cents: 6990,
    description: "O método Lean Startup para construir empresas inovadoras." },
  { cat: "negocios", title: "Pense Como um Monge", author: "Jay Shetty",
    publisher: "HarperCollins", isbn: "9786555111835", pages: 384,
    price_cents: 4490, original_price_cents: nil,
    description: "Treine sua mente para a paz e o propósito todos os dias." },

  { cat: "tecnologia", title: "Código Limpo", author: "Robert C. Martin",
    publisher: "Alta Books", isbn: "9788576082675", pages: 425,
    price_cents: 8990, original_price_cents: 10990,
    description: "Habilidades práticas do Agile Software Craftsmanship." },
  { cat: "tecnologia", title: "The Pragmatic Programmer", author: "David Thomas, Andrew Hunt",
    publisher: "Bookman", isbn: "9788577805648", pages: 384,
    price_cents: 9990, original_price_cents: 11990,
    description: "De aprendiz a mestre — princípios atemporais para programadores." },
  { cat: "tecnologia", title: "Domain-Driven Design", author: "Eric Evans",
    publisher: "Alta Books", isbn: "9788550800653", pages: 560,
    price_cents: 10990, original_price_cents: nil,
    description: "Atacando as complexidades no coração do software." },
  { cat: "tecnologia", title: "Designing Data-Intensive Applications", author: "Martin Kleppmann",
    publisher: "Novatec", isbn: "9788575228036", pages: 632,
    price_cents: 12990, original_price_cents: 14990,
    description: "As grandes ideias por trás de sistemas de dados confiáveis." },
  { cat: "tecnologia", title: "Refatoração", author: "Martin Fowler",
    publisher: "Novatec", isbn: "9788575227244", pages: 480,
    price_cents: 9990, original_price_cents: nil,
    description: "Aperfeiçoando o projeto de código existente — 2ª edição." },

  { cat: "filosofia", title: "Meditações", author: "Marco Aurélio",
    publisher: "Edipro", isbn: "9788572838665", pages: 192,
    price_cents: 2990, original_price_cents: 3990,
    description: "O diário filosófico do imperador estoico." },
  { cat: "filosofia", title: "Assim Falou Zaratustra", author: "Friedrich Nietzsche",
    publisher: "Companhia das Letras", isbn: "9788535919691", pages: 432,
    price_cents: 5990, original_price_cents: nil,
    description: "Um livro para todos e para ninguém." },
  { cat: "filosofia", title: "O Mundo de Sofia", author: "Jostein Gaarder",
    publisher: "Companhia das Letras", isbn: "9788535921083", pages: 568,
    price_cents: 5490, original_price_cents: 6490,
    description: "Romance da história da filosofia, ideal para iniciantes." },
  { cat: "filosofia", title: "A República", author: "Platão",
    publisher: "Edipro", isbn: "9788572839921", pages: 416,
    price_cents: 4990, original_price_cents: nil,
    description: "O diálogo fundador da filosofia política ocidental." },

  { cat: "infantil", title: "O Diário de um Banana", author: "Jeff Kinney",
    publisher: "Vergara & Riba", isbn: "9788576832300", pages: 224,
    price_cents: 3990, original_price_cents: 4490,
    description: "As desventuras de Greg Heffley em quadrinhos." },
  { cat: "infantil", title: "Harry Potter e a Pedra Filosofal", author: "J. K. Rowling",
    publisher: "Rocco", isbn: "9788532530783", pages: 264,
    price_cents: 4990, original_price_cents: 5990,
    description: "O primeiro ano de Harry em Hogwarts." },
  { cat: "infantil", title: "As Crônicas de Nárnia", author: "C. S. Lewis",
    publisher: "WMF Martins Fontes", isbn: "9788578270636", pages: 752,
    price_cents: 8990, original_price_cents: 10990,
    description: "A saga completa em volume único." },
  { cat: "infantil", title: "Reinações de Narizinho", author: "Monteiro Lobato",
    publisher: "Companhia das Letrinhas", isbn: "9788574066264", pages: 384,
    price_cents: 5990, original_price_cents: nil,
    description: "As aventuras do Sítio do Picapau Amarelo." },
  { cat: "infantil", title: "Marley e Eu", author: "John Grogan",
    publisher: "Prumo", isbn: "9788579140082", pages: 320,
    price_cents: 3990, original_price_cents: nil,
    description: "A história verdadeira do labrador mais bagunceiro do mundo." }
].freeze

PRODUCTS.each do |attrs|
  attributes = attrs.dup
  category_slug = attributes.delete(:cat)
  attributes[:cover_url] = cover(attributes[:isbn])
  slug = [attributes[:title], attributes[:author]].join("-").parameterize
  product = Product.find_or_initialize_by(slug: slug)
  product.category = cat.call(category_slug)
  product.assign_attributes(attributes)
  product.installments  ||= 12
  product.stock         ||= 50
  product.free_shipping = true if product.free_shipping.nil?
  product.save!
end

puts "Seeded #{Category.count} categories and #{Product.count} products."

if defined?(Comment)
  puts "Seeding comments..."
  COMMENT_TEMPLATES = [
    { body: "Esse livro vem com algum brinde? Tenho a edição antiga e queria saber se vale a pena substituir." },
    { body: "Vocês entregam para o interior do Ceará? Em quantos dias chega aqui?" },
    { body: "Esse exemplar tem capa dura ou brochura? A foto não deixa claro." },
    { body: "A tradução é da Companhia das Letras? Estou procurando uma edição específica." },
    { body: "Tem desconto se comprar 2 unidades? Quero presentear." }
  ].freeze
  NICKNAMES_COMMENTS = %w[Ricardo Sofia Henrique Vitor Larissa Patrícia Felipe André].freeze

  Product.find_each do |product|
    next if product.comments.size >= 2
    COMMENT_TEMPLATES.sample(2).each do |tpl|
      product.comments.create!(nickname: NICKNAMES_COMMENTS.sample, body: tpl[:body])
    end
  end
  puts "Comments: #{Comment.count}"
end

if defined?(Review)
  puts "Seeding reviews..."
  REVIEW_TEMPLATES = [
    { rating: 5, title: "Adorei do começo ao fim", body: "Leitura envolvente, recomendo demais para quem busca uma boa história." },
    { rating: 5, title: "Vale cada centavo", body: "Edição linda, chegou em perfeito estado e a leitura é deliciosa." },
    { rating: 4, title: "Muito bom",            body: "Gostei bastante; apenas algumas partes ficaram arrastadas, no geral excelente." },
    { rating: 4, title: "Boa surpresa",         body: "Comprei sem expectativa e foi melhor do que imaginava. Indico!" },
    { rating: 3, title: "Esperava mais",        body: "Bom livro mas alguns capítulos ficaram repetitivos para mim." },
    { rating: 5, title: "Já é um clássico aqui em casa", body: "Estou lendo pela segunda vez e descobrindo coisas novas." },
    { rating: 4, title: "Edição de qualidade",  body: "O acabamento é caprichado e a tradução flui bem." }
  ].freeze
  NICKNAMES = %w[Lucas Marina Joana Pedro Ana Rafael Beatriz Carla Tiago Henrique].freeze

  Product.find_each do |product|
    next if product.reviews_count >= 3
    sample = REVIEW_TEMPLATES.sample(3)
    sample.each_with_index do |tpl, i|
      product.reviews.create!(
        nickname: NICKNAMES.sample,
        rating:   tpl[:rating],
        title:    tpl[:title],
        body:     tpl[:body]
      )
    end
  end
  puts "Reviews: #{Review.count}"
end
