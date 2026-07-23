class Admin::BaseController < ApplicationController
  # Defines the admin base controller that all admin
  # controllers inherit from.

  before_action :authenticate_user!
  # Ensures the user is logged in before accessing any
  # admin page.

  before_action: require_admin
  # Ensures the user is an admin before accessing any admin page.

  private
  # Marks methods below as private helper methods.
  
  def require_admin
  # Defines a method to check if the current user is an admin.
    
    redirect_to root_path, alert: "Not authorized." unless current_user&.admin?
    # Redirects to homepage with an alert if the user is not an admin.
  end
end
