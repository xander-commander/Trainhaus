class CreateMilestoneItems < ActiveRecord::Migration[8.1]
  def change
    create_table :milestone_items do |t|
      t.references :milestone, null: false, foreign_key: true
      t.string :content
      t.boolean :completed

      t.timestamps
    end
  end
end
