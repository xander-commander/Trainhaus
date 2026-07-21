class AddDesignToProjects < ActiveRecord::Migration[8.1]
  def change
    add_column :projects, :design, :text
  end
end
