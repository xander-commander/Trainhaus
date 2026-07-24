class Admin::AssignmentsController < Admin::BaseController
  layout "admin"

  def index
    # Makes all saved assignments available to the assignment
    # list page.
    @assignments = Assignment.all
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
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def assignment_params
    params.require(:assignment).permit(
      :title,
      :description,
      :requirements,
      :design,
      milestones_attributes: [
        :title,
        :objective,
        :_destroy,
        {
          milestone_items_attributes: [
            :content,
            :_destroy
          ]
        }
      ]
    )
  end
end
