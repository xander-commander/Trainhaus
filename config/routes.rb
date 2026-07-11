Rails.application.routes.draw do
  get "home/index"
  # When someone visits "/", Rails sends the request
  # to HomeController -< index action.

  # Defines the root path route ("/")
  root "home#index"

  # get "/favicon.ico", to: redirect("/icon.svg")
  # If the browser requests /favicon.ico,
  # redirect it to /icon.svg instead.

  # Generates all authentication routes using Devise.
  devise_for :users, path: "", path_names: {
    sign_in: "login",
    # Changes defaut /users/sign_in to /login.
    sign_out: "logout",
    # Changes default /users/sign_out to /logout.
    sign_up: "apply"
    # Changes default /users/sign_up to /apply.
  }

  resources :projects do
    # Creates all standard REST routes:
    # index, show, new, create, edit, update, destroy
    # explicit way below
    # resources :projects, only: [:index, :show, :new,
    # :create, :edit, :update, :destroy]

    post :start, on: :member
    # Adds POST /projects/:id/start to begin (clone) project for user
  end

  resources :workspaces, only: [ :show ]
  # Creates route for viewing a user's cloned project workspace.

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  # Creates a health-check endpoint at /up
  # used by uptime monitors or load balancers.

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
