class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  def after_sign_up_path_for(resource)
    # After a user signs up successfully, redirect them to
    # /workspace so new users enter the environment immediately.
  end
end
