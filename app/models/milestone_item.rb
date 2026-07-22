class MilestoneItem < ApplicationRecord
  belongs_to :milestone
  # associates this record with a single milestone (adds milestone_id foreign key)
end
