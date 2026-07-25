class ApplicationController < ActionController::Base
  # This is the base controller for the entire application.
  # All other controllers inherit from this.
  # Shared logic lives here.

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern


  before_action :debug_session



  stale_when_importmap_changes
  # Changes to the importmap will invalidate the etag for HTML responses.


  private

  def debug_session
    Rails.logger.debug "USER: #{current_user&.id}"
    Rails.logger.debug "SESSION ID: #{request.session.id}"
  end

  protected
  # Devise requires this method to be protected.


  def after_sign_in_path_for(resource)
    if resource.admin?
      admin_root_path
    elsif resource.projects.exists?
      dashboard_path
    else
      assignments_path
    end
  end

  def after_sign_up_path_for(_resource)
    # Custom signup redirect method.  
    # Defines where Devise sends a user after successful registration.

    # This overrides Devise's signup redirect.
    # It runs after a user successfully creates an account.
    # _resource represents the newly registered user.
    # The underscore shows that Devise provides this value,
    # but this method doesn't use it.

    assignments_path
    # Sends new user to list of available assignments.
  end
end
