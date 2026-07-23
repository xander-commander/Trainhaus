class Admin::AssignmentsController < ApplicationController
  # This creates a controller (a file that handles web requests)
  # inside the admin section of the app.

  layout "admin"

  def index
    # This defines an "index" action. In Rails, index usually means
    # "show a list of things."

    @assignments = Assignment.all
    # This gets all records from the Assignments table in the DB.
    # The @ symbol makes this variable available to the view
    # (the HTML page) so it can display the assignments.
  end
end
