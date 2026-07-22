class Assignment < ApplicationRecord
  belongs_to :user
  # Associates this record with a single user.
  # (adds user_id foreign key)

  has_many :milestones, dependent: :destroy
  # Defines a one-to-may relationship and deletes
  # all associated milestones when this record is destroyed.

  validates :title, presence: true
  validates :description, presence: true
  validates :requirements, presence: true
  validates :design, presence: true
  # Ensures required fields are present before
  # saving to the database.
end
