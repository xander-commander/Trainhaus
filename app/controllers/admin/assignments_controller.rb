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

  def new
    @assignment = Assignment.new
  end

  def create
    @assignment = Assignment.new(assignment_params)

    if @assignment.save
      redirect_to admin_assignments_path, notice: "Assignment created"
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  private

  def assignment_params
    params.require(:assignment).permit(
      :title,
      :description,
      :design_link
    )
  end
end
