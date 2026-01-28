Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  devise_for :users

  post "/login", to: "authentication#login"
  delete "/logout", to: "authentication#logout"

  namespace :api do
    namespace :v1 do
      resources :books
      resources :authors
    end
  end
end
