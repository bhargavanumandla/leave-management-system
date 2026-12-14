require 'sidekiq/web'

Rails.application.routes.draw do

  resources :profiles
  resources :departments

  resources :leave_events
  root to: 'users#index'
  devise_for :users

  mount Sidekiq::Web, at: '/sidekiq'

end
