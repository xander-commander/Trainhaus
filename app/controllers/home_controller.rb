class HomeController < ApplicationController
  def index
    # Runs when someone visits "/".

    redirect_to assignments_path if user_signed_in?
    # If user is already logged in, send them
    # automatically to assignments page.
  end
end
