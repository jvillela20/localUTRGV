Rails.application.routes.draw do
  get "dashboard/index"
  get "users/new"
  get "users/create"

  resources :users, only: [:new, :create] do
    get 'verify/:verification_token', to: 'users#verify', as: 'verify'
  end
  
  resources :events

  resource :session
  resources :passwords, param: :token
  delete "/session", to: "sessions#destroy"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check
  get "landing", to: "landing#index"
  get "/dashboard", to: "dashboard#index"
  post '/dashboard', to: 'dashboard#create'
  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "landing#index"

  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  get "signup", to: "users#new"
  post "signup", to: "users#create"

  get 'maps/nearby', to: 'maps#nearby', as: 'nearby_maps'

  resources :eats
  resources :events
end
