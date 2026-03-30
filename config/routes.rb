Rails.application.routes.draw do
  resources :surveys, only: %w[show new create edit update]
  resources :questions, only: %w[destroy] do
    collection do
      patch :reposition, controller: "reposition", action: "update"
    end
  end

  root to: "surveys#new"
end
