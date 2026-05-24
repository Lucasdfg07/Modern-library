Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "home#index"

  resources :categories, only: %i[index show], param: :slug
  get  "search", to: "products#index", as: :search
  resources :products, only: %i[index show], param: :slug
end
