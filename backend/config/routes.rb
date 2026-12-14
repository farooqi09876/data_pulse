Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users, skip: :all

  namespace :api do
    namespace :v1 do
      post "auth/register", to: "registrations#create"
      post "auth/login", to: "sessions#create"
      post "auth/logout", to: "sessions#destroy"

      resources :websites, only: %i[index show create update destroy] do
        resources :imports, only: :create
        resources :metrics, only: :index
        resource :analytics, only: :show, controller: "analytics"
      end
    end
  end

  match "*path", to: "errors#not_found", via: :all
end
