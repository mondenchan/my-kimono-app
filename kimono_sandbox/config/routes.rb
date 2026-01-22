Rails.application.routes.draw do
  # Session routes (login/logout)
  get    "login",  to: "sessions#new"
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  # User registration
  get  "signup", to: "users#new"
  post "signup", to: "users#create"

  # Kimono logs (main resource)
  resources :kimono_logs do
    resource :like, only: [:create, :destroy]
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Root path
  root "kimono_logs#index"
end
