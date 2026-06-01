Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  resources :videos, only: [ :index, :show, :create ] do
    resources :video_critters, only: [ :create, :destroy ]
  end

  resources :critters, only: [ :index, :show, :create ] do
    member do
      post :upload_photos
    end
    resources :critter_links, only: [ :create, :destroy ]
  end

  get "about", to: "pages#about", as: :about
  get "microscope", to: "pages#microscope", as: :microscope

  # Defines the root path route ("/")
  root "videos#index"
end
