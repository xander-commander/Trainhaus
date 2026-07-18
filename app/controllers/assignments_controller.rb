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

  before_action :set_assignment, only: [ :show, :edit, :update, :destroy ]

  # This tells Rails:
  # "Before running the show action, run set_assignment first."
  #
  # This prevents repeating database lookup logic inside
  # the show method like this:
  #
  # def show
  #   @assignment = Assignment.find(params[:id])
  # end
  #
  # Also, this method only runs for :show
  # (not for index, new, or create).

  before_action :require_admin, only: [ :new, :create, :edit, :update, :destroy ]
  # This runs require_admin BEFORE the listed actions.
  #
  # It acts as authorization logic (role-based access control).
  # Only admin users are allowed to create, edit, update, or
  # delete assignments.
  #
  # Regular users can still access index, show, and start.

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

  def new
    # Handles Get /assignments/new

    # It prepares the form used to create a new assignment.

    @assignment = Assignment.new
    # This creates a new Assignment object in memory.
    #
    # Important:
    # This doesn't save anything to the database.
    #
    # It simply prepares an empty object so Rails form
    # helpers can bind to it.
  end

  def create
    # This method handles:
    # POST /assignments
    #
    # It receives form submission data and attemps to save
    # a new assignment.
    #

    @assignment = current_user.assignments.new(assignment_params)
    # This builds a new Assignment object through the user's
    # has_many :assignments association.
    #
    # Using current_user.assignments automatically sets:
    #   assignment.user_id = current_user.id
    #
    # This ensures the assignment is owned by the currently
    # logged-in user (in this case, an admin).
    #
    # assignments_params is defined below and filters incoming
    # form data using Strong Parameters for security.

    if @assignment.save
      # .save attempts to:
      # 1. Validate the data
      # 2. Insert a new row into the database.
      #
      # It returns true if successful,
      # false if validation fails.

      redirect_to @assignment, notice: "Assignment created successfully."
      # If save succeeds:
      # Redirect the browser to the assignment's show page.
      #
      # redirect_to @assignment is shorthand for:
      # /assignments/:id
      #
      # notice adds a flash message that displays on the next page.

    else
      # If validation fails:

      render :new, status: :unprocessable_entity
      # Re-render the new form.
      #
      # The @assignment object still contains user-submitted
      # data and validation errors.
      #
      # status 422 means:
      # "Request understood, but invalid data."
    end
  end

  def edit
    # This method handles:
    #   GET /assignments/:id/edit
    #
    # Example:
    #   /assignments/5/edit
    #
    # Purpose:
    # Display a form that allows updating an existing assignment.
    #
    # The assignment isn't fetched here because set_assignment already
    # ran before this method.
    #
    # That means @assignment is already loaded from the database.
    #
    # Rails will automatically render:
    # app/views/assignments/edit.html.erb
    #
    # The form in that view will bind to @assignments,
    # pre-filling existing values into the form fields.
    #
  end

  def update
    # This method handles:
    #   Patch /assignments/:id
    #
    # It receives updated form data and attempts
    # to modify an existing assignment in the database.
    #
    # set_assignment has already loaded the correct record
    # into @assignment before this method runs.

    if @assignment.update(assignment_params)
      # .update does two things internally:
      #
      # 1. Assigns the new attributes
      # 2. Calls .save automatically
      #
      # So this:
      #   @assignment.update(...)
      #
      # is equivalent to:
      #   @assignment.assign_attributes(...)
      #   @assignment.save
      #
      # It returns true if:
      # - Validations pass
      # - The database update succeeds

      redirect_to @assignment, notice: "Assignment updated successfully."
      #
      # If successful:
      # Redirect to the assignment's show page.
      #
      # This creates a clean PRG pattern:
      # Post -> Redirect -> Get
      #
      # Prevents duplicate form submissions if the user refreshes.

    else
      # If validation fails:
      #
      # The assignment was NOT uploaded in the database.
      #
      # @assignment now contains:
      # - The invalid submitted values
      # - Validation error messages

      render :edit, status: :unprocessable_entity
      #
      # Re-render the edit form.
      #
      # Important:
      # Render is used, (not redirect) so that:
      # - The error messages remain attached to the @assignment
      # - The user's input is preserved.
      #
      # Status 422 indicates:
      # "The request was well-formed, but contained invalid data."
    end
  end

  def destroy
    # This method handles:
    #   DELETE /assignments/:id
    #
    # It permanently removes a assignment from the database.
    #
    # set_assignment already loaded @assignment before this runs.

    @assignment.destroy
    # .destroy:
    # - Deletes the row from the database.
    # - Runs callbacks (if any exist)
    #   like before_destroy and after_destroy methods defined
    #   in the model before and after deleting the record.
    #
    #   This action is irreversible unless soft delete is
    #   implemented.

    redirect_to assignments_path, notice: "Assignment terminated successfully."
      # After deletion, redirect back the assignment index.
  end

  def start
    # Define a controller action called "start".
    # This runs when POST /assignments/:id/start is triggered.

    @assignment = Assignment.find(params[:id])
      # Find the assignment using the ID from the URL.
      # params[:id] comes from /assignments/1/start
      # This loads Assignment with ID = 1 from the database.
    
    if current_user.projects.exists?(status:"active")
      # Check if the currently logged-in user already
      # has a project with status "active".
      # exists? returns true or false.
        
      active_project = current_user.projects.find_by(status: "active")
      # If one exists, fetch that active project page.

      return
        # Stop running the rest of the method.
        # Prevents creating a second active project. 
  end

  project = current_user.projects.create!(
    assignment: @assignment,
    status: "active",
    started_at: Time.current
  )
    # If no active project exists: Create a new one that:
    # - Belongs to the current user
    # - Is linked to the current user
    # - Has status set to "active"
    # - Records the time it started
    
    redirect_to project_path(project)
      # After creating the project,
      # redirect the user to that project's show page. 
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

      params.require(:assignment).permit(:title, :description, :requirements)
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
