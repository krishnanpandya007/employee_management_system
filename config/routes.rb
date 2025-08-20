Rails.application.routes.draw do
  resources :evaluations
  resources :salaries
  resources :leave_applications
  resources :profiles
  devise_for :users, controllers: { registrations: "users/registrations" }
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  # get  "/profile/users/new", to: "profile#new_user",   as: :new_profile_user
  # post "/profile/users",     to: "profile#create_user", as: :profile_users  # resources :users

  get "/", to: "page#dashboard", as: :dashboard_page

  resources :departments
  # resources :leave_applications
  # resources :salaries
  # resources :evaluations
  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
