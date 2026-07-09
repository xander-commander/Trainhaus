class AddRoleToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :role, :integer, default: 0, null: false
    # Adds a new column named "role" to users table.
    # It stores a number (integer)
    # Default is 0, which means regular user.
    # null: false means the role can never be empty.
  end
end
