class Project < ApplicationRecord
  belongs_to :user
  # Each Project is connected to one User.
  # The projects table has a user_id column.
  # You can call project.user to get the owner.

  belongs_to :assignment
  # Each Project is connected to one Assignment.
  # The table has an assignment_id column.
  # You can call project.assignment to access it.
  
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
end
