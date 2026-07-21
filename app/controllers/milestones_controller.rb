class MilestonesController < ApplicationController
  
  before_action :authenticate_user!
  # This forces users to be logged in before viewing milestones.

  def show
    @milestone = milestone_data(params[:id])
  end

  private

  def milestone_data(id)
    # This method returns fake milestone data (like Base44 demo)

    case id
    when "1"
      {
        name: "Authentication & User Profiles",
        objective: "Build secure authentication and user profile structure.",
        sections: [
          {
            title: "Implementation Requirements",
            items: [
              "Create User model",
              "Add validations",
              "Implement sign up / login",
              "Build profile page"
            ]
          },
          {
            title: "Authorization Rules",
            items: [
              "Restrict profile editing",
              "Prevent unauthorized access"
            ]
          }
        ]
      }
    else
      nil
      # If milestone id doesn’t exist, return nil
    end
  end

end
