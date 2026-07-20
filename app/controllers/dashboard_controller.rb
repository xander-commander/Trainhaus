class DashboardController < ApplicationController
  before_action :authenticate_user!
  # Runs this method before any action in this controller.
  # Ensures only logged-in users can access the dashboard.
  # If not logged-in, user is redirected to login page.
  
  def index
    # This method runs when someone visits /dashboard.
    # Corresponds to app/views/dashboard/index.html.erb

    @active_project = current_user.projects.find_by(status: "active")
    # Looks at the currently logged-in user.
    # Searches their projects.
    # Finds the FIRST project with status = "active".
    # Returns nil if none is found.
    # Stored in instance variable so the view can access it.

    @completed_projects = current_user.projects.where(status: "completed")
    # Gets ALL projects for current user.
    # Filters them by status = "completed".
    # Returns an ActiveRecord collection (could be empty).
    # Also available in the view.
  end
end
