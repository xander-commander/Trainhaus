class ProjectsController < ApplicationController
  
  before_action :authenticate_user!
  # Ensures only logged-in users can access projects.
  
  def show
    @project = current_user.projects.find(params[:id])
    # Finds the project by ID, but only among the current
    # user's projects.
    #
    # This prevents someone from manually changing the
    # URL to access another user's project.
  end
end
