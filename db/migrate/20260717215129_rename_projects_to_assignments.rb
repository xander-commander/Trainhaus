class RenameProjectsToAssignments < ActiveRecord::Migration[8.1]
  def change
    rename_table :projects, :assignments
  end
end
