Rails.application.routes.draw do
  root to: "pages#home"
  devise_for :users, controllers: { registrations: 'users/registrations' }

  resources :users
  resources :cameras
  resources :bookings

  # www.potato.com/profile

  get '/profile', to: 'pages#profile', as: :profile
  get '/profile/edit', to: 'users#edit', as: :edit_user_profile


  end


  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
