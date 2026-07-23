class ApplicationController < ActionController::Base
  # This is the base controller for the entire application.
  # All other controllers inherit from this.
  # Shared logic lives here.

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern


  before_action :debug_session



  stale_when_importmap_changes
  # Changes to the importmap will invalidate the etag for HTML responses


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
end
