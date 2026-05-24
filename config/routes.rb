Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "home#index"

  resources :categories, only: %i[index show], param: :slug
  get  "search", to: "products#index", as: :search
  resources :products, only: %i[index show], param: :slug do
    resources :reviews,  only: %i[create]
    resources :comments, only: %i[create]
  end

  resource :cart, only: %i[show] do
    post   "items",               to: "carts#add_item",    as: :add_item
    patch  "items/:line_item_id", to: "carts#update_item", as: :update_item
    delete "items/:line_item_id", to: "carts#remove_item", as: :remove_item
  end
end
