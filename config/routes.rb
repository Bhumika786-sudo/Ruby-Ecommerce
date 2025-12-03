Rails.application.routes.draw do
  get 'orders/index'
  get 'orders/show'
  devise_for :users, controllers: {
    registrations: 'users/registrations'
  }
  ActiveAdmin.routes(self)

  root "products#index"

  resources :products, only: [:index, :show]
  resources :orders, only: [:index, :show]
  
  resource :cart, only: [:show], controller: :cart do
    post :add_item
    post :remove_item
    post :update_quantity
  end

  resources :checkout, only: [:new, :create] do
    collection do
      get :success
      get :cancel
    end
  end

  get "pages/:permalink", to: "pages#show", as: :page
end
