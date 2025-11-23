Rails.application.routes.draw do
  devise_for :users

  # Dashboard
  root "dashboard#index"

  # Clients and nested Projects
  resources :clients do
    resources :projects do
      collection do
        patch :reorder
      end
    end
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
