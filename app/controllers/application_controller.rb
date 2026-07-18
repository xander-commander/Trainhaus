class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  stale_when_importmap_changes
  # Changes to the importmap will invalidate the etag for HTML responses

  protected
  # Devise requires this method to be protected.

  def after_sign_in_path_for(resource)
    # Overrides Devise default redirect after login.
    
    active_project = resource.projects.find_by(status: "active")
    # Look for a project belonging to this user
    # where the status is "active".
    
    return project_path(active_project) if active_project
    # If an active project exists,
    # redirect the user directly to that project's page.
  
    assignments_path
    # If no active project exists,
    # redirect the user to the assignments index page.
    
  end

  def after_sign_up_path_for(resource)
    # if app meets minimum qualifications, redirect to application
    # review page, if not, to a page that kindly tells them their
    # application did not meet the min. qualifications.
    assignment_path
  end
end
