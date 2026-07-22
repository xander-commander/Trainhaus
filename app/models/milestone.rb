class Milestone < ApplicationRecord
  belongs_to :assignment
  # associates this record with a single assignment
  # (adds assignment_id foreign key)

  has_many :milestone_items, dependent: :destroy
  # defines a one-to-many relationship and deletes
  # all associated milestone_items when this record
  # is destroyed
end
