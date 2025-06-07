Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  #  localhost:3000/users
  devise_for :users
  # resources :books # localhost:3000/books
  post "login", to: "authentication#login"

  namespace :api do
    namespace :v1 do
      resources :books
      resources :authors
    end
  end
end
