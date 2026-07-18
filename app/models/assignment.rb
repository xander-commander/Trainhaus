class Assignment < ApplicationRecord
  belongs_to :user

  validates :title, presence: true
  validates :description, presence: true
  validates :requirements, presence: true
  # Ensures required fields are present before
  # saving to the database.
end
