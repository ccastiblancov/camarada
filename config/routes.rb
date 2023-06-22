Rails.application.routes.draw do
  root to: "pages#home"
  devise_for :users

  resources :users
  resources :bookings
  resources :cameras do
    collection do
      get :my_cameras
    end
  end

  get '/profile', to: 'pages#profile', as: :profile
end


  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
