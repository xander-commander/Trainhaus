class AssignmentsController < ApplicationController
  before_action :authenticate_user!
  # "before_action is a Rails hook.
  # A hook is a point where Rails runs your code
  # automatically at a specific lifecycle moment.
  # Here it means: run this method BEFORE any action below.
  #
  # authenticate_user! is provided by Devise.
  # It ensures a user must be logged in.
  #
  # If a user is not logged in, Rails will redirect them
  # to the login page automatically.

  before_action :set_assignment, only: [ :show, :start ]
  # Loads the selected assignment before showing or starting it.

  def index
    # Handles Get /assignments.
    # Retrieve all assignments and display them.

    @assignments = Assignment.all
    # Assignment is an ActiveRecord model (database table).
    #
    # .all retrieves every row from the assignments table.
    #
    # The result is stored in @assignments.
    # Instance variables (starting with @) are automatically
    # available inside the corresponding view file.
  end

  def show
    # This method handles:
    #   Get /assignments/:id
    #
    # Example:
    #   /assignments/5
    #
    # We don't write database logic here because
    # set_assignment already ran BEFORE this method.
    #
    # That method loaded the assignment into the @assignment
    # instance variable.
    #
    # def show is still needed because Rails needs
    # an action method to handle the request and
    # render the show page. The before_action only
    # prepares @assignment; show is the actual endpoint
    # that uses it for the response.
  end

  def start
    # Controller action triggered by POST /assignments/:id/start

    @assignment = Assignment.find(params[:id])
    # Loads the selected assignment from database.

    project = current_user.projects.build(
      assignment: @assignment,
      status: "active",
      started_at: Time.current
    )
    # Build a new project linked to:
    # - current user
    # - selected assignment
    # Doesn't save yet
    # Allows validations + snapshot callback to run

    if project.save
      # Attempts to save project
      # Runs:
      # - snapshot copy callback
      # - only_one_active_project validation
      # - cannot_reuse_assignment validation

      redirect_to project_path(project), notice: "Project started successfully."
      # If validation fails (duplicate or active project exists):
      # alert: project.errors.full_messages.to_sentence
    end
  end

  private
    # Everything below this line is private.
    #
    # Private methods cannot be accessed directly via a URL.
    #
    # They're internal helper methods used by this controller.

    def set_assignment
      # This method loads a assignment from the database
      # using the ID provided in the URL.

      @assignment = Assignment.find(params[:id])
      # params[:id] extracts the ID from the route.
      #
      # Example:
      #   GET /assignments/10
      #   params[:id] = "10"
      #
      # Project.find(10) retrieves that row from the database.
      #
      # If no record is found, Rails automatically raises an error.
    end

    def assignment_params
      # This method implements "Strong Parameters."
      #
      # It protects against mass assignment attacks.
      #
      # Without this, a user could submit unwanted fields like:
      #   admin: true
      #   created_at: some_fake_time

      params.require(:assignment).permit(:title, :description, :requirements, :design)
      # require(:assignment)
      #   Ensures parameters are nested under "assignment".
      #
      # permit(:title, :description)
      #   Only allows these two fields to be saved.
    end

    def require_admin
      # This method ensures the current user has admin privileges.

      unless current_user&.admin?
        # current_user is provided by Devise.
        #
        # admin? checks whether the user has admin status.
        #
        # &. is the safe navigation operator.
        # It prevents errors if current_user is nil.

        redirect_to assignments_path, alert: "Not authorized."
        # If the user is not an admin:
        # Redirect them back to /assignments.
        #
        # alert creates a flash message that appears once.
      end
    end
end
