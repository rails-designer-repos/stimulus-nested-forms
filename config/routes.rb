Rails.application.routes.draw do
  resources :surveys, only: %w[show new create]

  root to: "surveys#new"
end
