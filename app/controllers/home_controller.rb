class HomeController < ApplicationController
  def index
    # Runs when someone visits "/".
    
    redirect_to workspace_path if user_signed_in?
    # If user is already logged in, send them
    # automatically to workspace.
  end
end
