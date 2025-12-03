Rails.application.routes.draw do
  devise_for :users
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  root "products#index"

  resources :products, only: [:index, :show]
  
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
