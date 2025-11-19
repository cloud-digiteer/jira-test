Rails.application.routes.draw do
  resources :projects do
    resources :tickets, shallow: true do
      resources :comments, only: [:create]
      member do
        post 'transition'
        patch 'assign'
      end
    end
  end
  
  resources :users, only: [:index, :show] # For role management, etc.
  root to: 'projects#index'
end