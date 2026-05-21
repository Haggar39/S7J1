Rails.application.routes.draw do
  get "home/index"

  devise_for :users

  root "events#index"
  resources :events
  resources :users, only: [:show]

end
