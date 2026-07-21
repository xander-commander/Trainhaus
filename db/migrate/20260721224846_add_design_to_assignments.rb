class AddDesignToAssignments < ActiveRecord::Migration[8.1]
  def change
    add_column :assignments, :design, :text
  end
end
