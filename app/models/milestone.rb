class Milestone < ApplicationRecord
  # Every milestone belongs to one assignment.
  belongs_to :assignment

  # Removing a milestone also removes all of its milestone items.
  has_many :milestone_items, dependent: :destroy
  accepts_nested_attributes_for :milestone_items,
    allow_destroy: true,
    reject_if: :all_blank
end
