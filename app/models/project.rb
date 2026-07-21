class Project < ApplicationRecord
  belongs_to :user
  # Each Project is connected to one User.
  # The projects table has a user_id column.
  # You can call project.user to get the owner.

  belongs_to :assignment
  # Each Project is connected to one Assignment.
  # The table has an assignment_id column.
  # You can call project.assignment to access it.

  before_validation :copy_assignment_snapshot, on: :create
  # Runs before validations when a new project is created.
  # Copies assignment fields into project.
  # Ensures snapshot data is saved.

  validate :only_one_active_project, on: :create
  # Before saving a new Project, Rails runs this method.
  # It only runs when creating, not updating.
  # If it adds an error, the project will not save.

  private
  # Methods below this are internal helper methods.
  # They cannot be called from outside the model.
  # Keeps validation logic private.

  def only_one_active_project
    # This defines the custom validation rule.
    # Rails runs this automatically during creation.

    if user.projects.where(status: "active").exists?
      # Get all projects for this user.
      # Filter them to ones with status "active".
      # Check if at least one active project exists.

      errors.add(:base, "You already have an active project.")
      # Add an error to this project.
      # :base means it's not tied to one field.
      # This stops the record from being saved.
    end
  end

  def copy_assignment_snapshot
    # Copies assignment data into project.
    # Runs automatically before validation.
    # Only when creating a new project.

    return unless assignment
    # Stop here if there's no assignment.
    # This prevents errors from trying to use something
    # that doesn't exist.

    self.title = assignment.title
    # Copies title from assignment into projecet record.

    self.description = assignment.description
    # Copies description from assignment into projecet record.

    self.requirements = assignment.requirements
    # Copies requirements from assignment into projecet record.

    self.design = assignment.design
    # Copies design from assignment into project record.
  end
end
