class Admin::DashboardController < Admin::BaseController
  layout "admin"
  # Make the controller use the Admin layout.

  def index
    @total_users = User.count
    # Counts every saved user account in the database.

    completed_milestones = Milestone.joins(:milestone_items)
      .group("milestones.id")
      .having("COUNT(milestone_items.id) > 0")
      .having(
        "COUNT(milestone_items.id) = " \
        "SUM(CASE WHEN milestone_items.completed = TRUE THEN 1 ELSE 0 END)"
      )
    # Finds milestones that have items and whose items are all completed.

    @milestones_awaiting_review = completed_milestones.count.size
    # Counts the completed milestones that are ready for an admin review.

    @projects_awaiting_final_review = Project.where(status: "completed").count
    # Counts completed projects that are ready for their final review.

    @applications_awaiting_review = User.user.count
    # Counts non-admin accounts created through the application signup page.
  end
end
