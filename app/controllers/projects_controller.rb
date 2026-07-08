class ProjectsController < ApplicationController
  before_action :authenticate_user!

  def index
    @projects = Project.all
  end

  def show
    @project = Projects.all
  end
  
  def start
    project = Project.find(params[:id])
    
    user_project = current_user.user_projects.find_or_create_by(project:project)

    redirect_to workspace_path(user_project)
  end
end
