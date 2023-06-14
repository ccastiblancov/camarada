Rails.application.routes.draw do
  devise_for :users
  root to: "pages#home"
  resources :users
  resources :cameras
  resources :bookings

  # www.potato.com/profile

  get '/profile', to: 'pages#profile', as: :profile


  # get "contact",         to: "pages#contact",    as: :contact

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
end
