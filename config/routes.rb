Rails.application.routes.draw do
  devise_for :users
  root to: "products#index"

  resources :products, only: [:index, :show]

  resource :cart, only: [:show] do
    post :checkout
  end

  resources :order_items, only: [:create, :update, :destroy]
  resources :orders, only: [:show]

  get "up" => "rails/health#show", as: :rails_health_check
end
