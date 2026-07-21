class CreateMilestones < ActiveRecord::Migration[8.1]
  def change
    create_table :milestones do |t|
      t.references :assignment, null: false, foreign_key: true
      t.string :title
      t.text :objective

      t.timestamps
    end
  end
end
