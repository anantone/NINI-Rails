Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  root to: "pages#menu"

  get "/whitepaper", to: "pages#whitepaper"
  get "/paperwhite", to: "pages#paperwhite"

  # Search feature
  get "/search", to: "pages#search"

  # Haiku feature
  get "/genie1", to: "pages#genie1"
  get "/genie2", to: "pages#genie2"
  post "/genie2", to: "pages#genie2"
  get "/genie3", to: "pages#genie3"
  post "/genie3", to: "pages#genie3"
  post "/genie4", to: "pages#genie4"

  # Suggestions feature
  get "/suggestions", to: "pages#suggestions"
  post "/suggested", to: "pages#suggested"
end
