Rails.application.routes.draw do
  root to: "pages#home"
  devise_for :users

  resources :users
  resources :cameras
  resources :bookings


  get '/profile', to: 'pages#profile', as: :profile


  # get '/camera', to: 'cameras#show', as: :camera


  end


  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
