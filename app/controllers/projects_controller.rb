class ProjectsController < ApplicationController
  # Defines ProjectsController
  # Inherits from ApplicationController
  # Handles project-related requests

  before_action :authenticate_user!
  # Ensures user must be logged in.
  # Protects all actions in this controller.
  
  layout "dashboard"
  # Users dashboard layout instead of default layout.
  # Wraps content inside sidebar shell.
  
  def index
    @projects = current_user.projects
    # Loads projects belonging to logged-in user.
    # Stores them in @projects variable.
    # Makes them available in the view.
  end

  def show
    @project = current_user.projects.find(params[:id])
    # Finds the project by ID, but only among the current
    # user's projects.
    #
    # This prevents someone from manually changing the
    # URL to access another user's project.
  end
end
