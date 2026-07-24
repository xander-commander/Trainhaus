class Assignment < ApplicationRecord
  belongs_to :user

  # Removing an assignment also removes the milestones that belong to it.
  has_many :milestones, dependent: :destroy
  accepts_nested_attributes_for :milestones, allow_destroy: true, reject_if: :all_blank

  validates :title, presence: true
  validates :description, presence: true
  validates :requirements, presence: true
  validates :design, presence: true

  # Turns each nonblank line of requirements text into one clean list item.
  def requirement_list
    requirements.to_s.lines(chomp: true).map(&:strip).reject(&:blank?)
  end
end
