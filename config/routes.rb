Rails.application.routes.draw do
  get "milestones/show"
  get "dashboard/index"
  get "projects/show"
  get "home/index"
  # When someone visits "/", Rails sends the request
  # to HomeController -< index action.

  get "/dashboard", to: "dashboard#index", as: :dashboard
  # Creates "/dashboard route
  # Sends request to DashboardController
  # Creates helper method dashboard_path

  namespace :admin do
  # Creates an admin namespace, so every route inside
  # starts with /admin and maps to controllers inside
  # the admin models.
  # A namespace groups routes and controllers under a
  # shared prefix and module.
      
    root to: "dashboard#index"
    # Sets the admin homepage route to
    # Admin::DashboardController#index

    resources :assignments do
    # Create RESTful routes for assignments inside the
    # admin namespace. A RESTful route in Rails maps
    # HTTP verbs to standard CRUD controller actions
    # for a resource.

      resources :milestones do
      # Creates nested milestone routes under each assignment.

        resources :milestone_items, only: [:create, :destroy]
        # Creates only create and destroy routes for
        # milestone_items under each milestone.
      end
    end
  end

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

  resources :assignments do
    # Create all standard RESTful routes for assignments:
    # (index, show, new, create, edit, update, destroy)
    
    resources :milestones do
      # Creates nested RESTful routes for milestones
      # under assignments
      
      resources :milestone_items, only: [:create, :update, :destroy]
      # Creates nested routes for milestone items (create, update,
      # delete only)
    end

    member do
      # "member" means this route works on a single
      # assignment and requires an :id in the URL.

      post :start
      # Create a POST route called "start"
      # for a specific assignment.
      # Example URL: POST /assignments/1/start
    end
  end

  resources :projects, only: [ :index, :show ] do
    # This creates routes (URLs) for the "projects" resource.
    # "only: [:show]" means only allow viewing one project.
    # It generates GET /projects/:id -> projects#show

    member do
      # "member" means this route applies to ONE specific project.
      # It will require a project ID in the URL.
      # Example: /projects/1/complete
    end
  end

  resources :milestones, only: [ :show ]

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
