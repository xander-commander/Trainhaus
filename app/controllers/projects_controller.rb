class ProjectsController < ApplicationController
  # This class defines a controller responsible for
  # handling all HTTP requests related to "projects".
  #
  # In general backend terms:
  # This is a request handler for routes like:
  #   GET   /projects
  #   GET   /projects/:id
  #   GET   /projects/new
  #   POST  /projects
  #
  # Rails automatically connects these routes to methods
  # inside this class based on namming conventions.
  
  before_action :authenticate_user!
  # "before_action is a Rails hook.
  # A hook is a point where Rails runs your code
  # automatically at a specific lifecycle moment.
  # Here it means: run this method BEFORE any action below.
  #
  # authenticate_user! is provided by Devise.
  # It ensures a user must be logged in.
  #
  # If a user is not logged in, Rails will redirect them
  # to the login page automatically.
   
  before_action :set_project, only: [:show]
  
  # This tells Rails:
  # "Before running the show action, run set_project first."
  #
  # This prevents repeating database lookup logic inside
  # the show method like this:
  #
  # def show
  #   @project = Project.find(params[:id])
  # end
  #
  # Also, this method only runs for :show
  # (not for index, new, or create).
 
  before_action :require_admin, only: [:new, :create]
  # This runs require_admin BEFORE the new and create actions.
  #
  # It acts as authorization logic (role-based access control).
  # Only admin users are allowed to create projects.
  
  def index
    # Handles Get /projects.
    # Retrieve all projects and display them.
  
    @projects = Project.all
    # Project is an ActiveRecord model (database table).
    #
    # .all retrieves every row from the projects table.
    #
    # The result is stored in @projects.
    # Instance variables (starting with @) are automatically
    # available inside the corresponding view file.
  end

  def show
    # This method handles:
    #   Get /projects/:id
    #
    # Example:
    #   /projects/5
    #
    # We don't write database logic here because
    # set_project already ran BEFORE this method.
    #
    # That method loaded the project into the @project
    # instance variable.
    #
    # def show is still needed because Rails needs
    # an action method to handle the request and
    # render the show page. The before_action only
    # prepares @project; show is the actual endpoint
    # that uses it for the response.
  end

  def new
    # Handles Get /projects/new
   
    # It prepares the form used to create a new project.
     
    @project = Project.new
    # This creates a new Project object in memory.
    #
    # Important:
    # This doesn't save anything to the database.
    #
    # It simply prepares an empty object so Rails form
    # helpers can bind to it.
  end

  def create
    # This method handles:
    # POST /projects
    #
    # It receives form submission data and attemps to save
    # a new project.
    #
    
    @project = Project.new(project_params)
    # This builds new Project object using only permitted
    # parameters.
    #
    # project_params is defined below and filters incoming
    # form data for security.
    
    if @project.save
      # .save attempts to:
      # 1. Validate the data
      # 2. Insert a new row into the database.
      #
      # It returns true if successful,
      # false if validation fails.
      
      redirect_to @project, notice: "Project created successfully."
      # If save succeeds:
      # Redirect the browser to the project's show page.
      #
      # redirect_to @project is shorthand for:
      # /projects/:id
      #
      # notice adds a flash message that displays on the next page.
    
    else
      # If validation fails:
      
      render :new, status: :unprocessable_entity
      # Re-render the new form.
      #
      # The @project object still contains user-submitted data and validation errors.
      #
      # status 422 means:
      # "Request understood, but invalid data."
    end
  end

  private
  # Everything below this line is private.
  #
  # Private methods cannot be accessed directly via a URL.
  #
  # They're internal helper methods used by this controller.
 
    def set_project
      # This method loads a project from the database
      # using the ID provided in the URL.

      @project = Project.find(params[:id])
      # params[:id] extracts the ID from the route.
      #
      # Example:
      #   GET /projects/10
      #   params[:id] = "10"
      #
      # Project.find(10) retrieves that row from the database.
      #
      # If no record is found, Rails automatically raises an error.
    end

    def project_params
      # This method implements "Strong Parameters."
      #
      # It protects against mass assignment attacks.
      #
      # Without this, a user could submit unwanted fields like:
      #   admin: true
      #   created_at: some_fake_time

      params.require(:project).permit(:title, :description)
      # require(:project)
      #   Ensures parameters are nested under "project".
      #
      # permit(:title, :description)
      #   Only allows these two fields to be saved.     
    end

    def require_admin
      # This method ensures the current user has admin privileges.

      unless current_user&.admin?
        # current_user is provided by Devise.
        #
        # admin? checks whether the user has admin status.
        #
        # &. is the safe navigation operator.
        # It prevents errors if current_user is nil.
        
        redirect_to projects_path, alert: "Not authorized."
        # If the user is not an admin:
        # Redirect them back to /projects.
        #
        # alert creates a flash message that appears once.  
     end
  end
end




















