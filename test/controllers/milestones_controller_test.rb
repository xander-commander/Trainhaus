require "test_helper"

class MilestonesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @milestone = milestones(:one)

    post login_url, params: {
      email: @user.email,
      password: "password"
    }
  end

  test "should get show" do
    get milestones_show_url
    assert_response :success
  end
end
