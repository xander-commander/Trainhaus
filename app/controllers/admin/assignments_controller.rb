class Admin::AssignmentsController < Admin::BaseController
  layout "admin"

  before_action :set_assignment, only: [ :show, :edit, :update, :destroy ]
  # Loads the selected assignment before showing, editing, updating,
  # or deleting it.

  def index
    # Makes all saved assignments available to the assignment
    # list page.
    @assignments = Assignment.includes(:milestones).order(created_at: :desc)
    # Loads assignments & their milestones together, w/ newest first.
  end

  def show
    # Starts the action for viewing one complete assignment.
    # set_assignment already loaded the assignment.
    # Rails will display app/views/admin/assignments/show.html.erb
  end

  def new
    # Builds unsaved records so the form starts with one
    # milestone and one item.

    @assignment = current_user.assignments.new
    # Creates new unsaved assignment belonging to logged-in
    # user.

    milestone = @assignment.milestones.build
    # Creates a new unsaved milestone connected to the
    # assignment.

    milestone.milestone_items.build
    # Creates a new unsaved item connected to the milestone.

    # .build creates a new Ruby object connected to its parent,
    # but it doesn't save it to the DB yet.
  end

  def create
    # Building through current_user automatically gives the assignment its required user.
    @assignment = current_user.assignments.new(assignment_params)

    if @assignment.save
      redirect_to admin_assignments_path,
        notice: "Assignment created"
      # Sends the user to the assignment list & displays a success message.
    else
      # Runs when Rails cannot save the assignment.

      render :new, status: :unprocessable_entity
      # Shows the form again with errors and returns an HTTP 422 status.
    end
  end

  def edit
    # Starts the edit action.
    # set_assignment already loaded the assignment.
    # Rails automatically displays app/views/admin/assignments/edit.html.erb
  end

  def update
    # Starts the update action after the edit form is submitted.

    if @assignment.update(assignment_params)
      # Tries to update the assignment using the allowed form info.

      redirect_to admin_assignments_path, notice: "Assignment updated"
      # Returns to the admin assignment list & displays a success message.

    else
      # Runs when Rails cannot update the assignment.

      render :edit, status: :unprocessable_entity
      # Shows the edit form again with validation errors.
    end
  end

  def destroy
    # Starts the delete action.

    @assignment.destroy
    # Deletes the assignment & its connected milestones & items.

    redirect_to admin_assignments_path, notice: "Assignment deleted", status: :see_other
    # Returns to the assignment list using the correct response for a deletion.
    # :see_other after deletion, tell browser to stop deleting & go view this page.
  end

  private

  def assignment_params
    # Creates a method that controls which form information Rails is allowed to use.

    params.require(:assignment).permit(
      # Requires the submitted form to contain an assignment section, then starts
      # the allowed-fields list.

      :title,
      :description,
      :requirements,
      :design,
      milestones_attributes: [
        :id,
        :title,
        :objective,
        :_destroy,
        {
          milestone_items_attributes: [
            :id,
            :content,
            :_destroy
          ]
        }
      ]
    )
  end

  def set_assignment
    # Creates a private method for finding one assignment.

    @assignment = Assignment.includes(milestones: :milestone_items).find(params[:id])
    # Loads the assignment, its milestones, and all milestone items together.
  end
end
