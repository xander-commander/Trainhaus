class ApplicationController < ActionController::Base
  # This is the base controller for the entire application.
  # All other controllers inherit from this.
  # Shared logic lives here.

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  stale_when_importmap_changes
  # Changes to the importmap will invalidate the etag for HTML responses

  protected
  # Devise requires this method to be protected.

  # After user logs in
  def after_sign_in_path_for(resource)
    # Overrides Devise default redirect after login.
    # It runs automatically after successful login.
    # "resource" represents the logged-in user.

    if resource.projects.exists?
      # Checks if the user has at least one project.
      # Uses an efficient SQL EXISTS query.
      # Does not load full project records.

      dashboard_path
      # Redirects to the dashboard page.
      # Only runs if user has current project.

    else
      # Runs if the user has no projects.
      # Means they haven't selected an assignment yet.
      # Handles first-time login case.

      assignments_path
      # Redirects to assignments page.
      # Allows user to choose a project.
      # Keeps onboarding flow clean.
    end
  end

  # After user signs up
  def after_sign_up_path_for(resource)
    # This overrides Devise's signup redirect.
    # Always runs after successful registration.
    # Resource again represents the new user.

    assignment_path
    # Sends new users to assignments page
    # Begins onboarding flow immediately.
    # Avoids empty dashboard confusion.
  end

  def after_sign_in_path_for(resource)
  # Overrides Devise's method to customize where users
    # go after signing in.
    
    if resource.admin?
    # Checks if the signed-in user (resource) has admin privileges.
      
      admin_root_path
      # If admin, redirect to the admin dashboard.
    
    else
    # Otherwise, for regular users...
      
      dashboard_path
      # Redirect to the regular user dashboard
    end
  end
end
