class User < ApplicationRecord
  has_many :assignments, dependent: :destroy
  # A user can own multiple projects.
  #
  # This sets up a one-to-many relationship:
  #   One user -> Many assignmentss
  #
  # It allows us to do things like:
  #   user.assignments

  # If you add dependent: destroy deleting a user
  # will also delete assignments they created.

  def admin?
    role == "admin"
  end

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :timeoutable

  enum :role, { user: 0, admin: 1 }
  # First argument is the attribue name (:role)
  # Second argument is the hash of values
  # This tells Rails:
  # 0 means normal user
  # 1 means admin
  # It also gives helpful methods like:
  # user.admin? -> returns true if the user is an admin

  before_create :assign_first_user_as_admin
  # Runs before a new user is saved.

  def admin?
    role.to_s == "admin"
  end

  private
  # Methods below this line are only used inside this model.
  # They cannot be called from outside the class.

  def assign_first_user_as_admin
    self.role = :admin if User.none?
    # If there are no users in the database yet,
    # make this new user an admin..
  end
end
