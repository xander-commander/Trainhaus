class ProjectsController < ApplicationController
  before_action :authenticate_user!
  # Runs before every action in this controller.
  # Ensures user must be logged in (Devise method).

  def index
    @projects = Project.all
    # Queries the database and returns an array of Project objects.
  end

  def show
    @project = Project.find(params[:id])
    # Finds one project using the id from the URL.
  end

  def start
    project = Project.find(params[:id])

    user_project = current_user.user_projects.find_or_create_by(project: project)

    redirect_to workspace_path(user_project)
  end
end
