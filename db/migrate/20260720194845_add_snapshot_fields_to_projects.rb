class AddSnapshotFieldsToProjects < ActiveRecord::Migration[8.1]
  def change
    add_column :projects, :title, :string
    add_column :projects, :description, :text
    add_column :projects, :requirements, :text
  end
end
