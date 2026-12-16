Rails.application.routes.draw do
  namespace :api do
    resources :projects, only: %i[ index show create ] do
      member do
        patch :archive
      end
      resources :tasks, only: %i[ index create ]
    end

    resources :tasks, only: [] do
      member do
        patch :complete
      end
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
