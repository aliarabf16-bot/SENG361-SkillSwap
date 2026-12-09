Rails.application.routes.draw do
  root "dashboard#index"

  resources :students
  resources :skills
  resources :help_requests
  resources :learning_sessions

  get "up" => "rails/health#show", as: :rails_health_check
end