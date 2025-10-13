Rails.application.routes.draw do
  resources :job_sites
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index"
  get "start_drive", to: "home#start_drive_form"
  post "start_drive", to: "home#start_drive_submit", as: :start_drive_submit
  get "end_drive/:id", to: "home#end_drive_form", as: :end_drive_form
  post "end_drive/:id", to: "home#end_drive_submit", as: :end_drive_submit
  resources :job_sites
  resources :drive_logs do
    member do
      get :destroy_confirm
    end
  end
end
