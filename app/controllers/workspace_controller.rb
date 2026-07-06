class WorkspaceController < ApplicationController
  # This class defines a controller.
  # Controllers handle incoming web requests & decide what to show.
  
  before_action :authenticate_user!
  # This line comes from Devise; means "before running any action
  # in this controller, make sure the user is logged in."  
  
  # If the user isn't logged in, Devise will automatically
  # redirect them to the login page.

  
  def index
    # This method runs when soneone visits /workspace.
    #
    # Rails will automatically render:
    # app/views/workspace/index.html.erb because the method
    # name is index and Rails follows naming conventions.
  end
end
