class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  protected
  # Devise requires this method to be protected.

  def after_sign_in_path_for(resource)
    # Overrides Devise default redirect after login.
    assignments_path
  end

  def after_sign_up_path_for(resource)
    # if app meets minimum qualifications, redirect to application
    # review page, if not, to a page that kindly tells them their
    # application did not meet the min. qualifications.
  end
end
