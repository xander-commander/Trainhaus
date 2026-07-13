class Project < ApplicationRecord
  belongs_to :user
  # Each project belongs to a single user.
  #
  # This creates the inverse of:
  #   has_many :projects
  #                                                                             
  # It adds:
  #   project.user
  #
  # It also requires a user_id foreign key
  # column in the projects table.
  #
  # In the app:
  # Projects are created by admins, so this tracks
  # which admin created it.
  
  validates :title, presence: true
  validates :description, presence: true
  validates :requirements, presence: true
  # Ensures required fields are present before
  # saving to the database.
end
