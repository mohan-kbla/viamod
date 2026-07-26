require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(
      email: 'test@viamod.com',
      password: 'password123',
      firstName: 'Test',
      lastName: 'User',
      role: 'SUPER_ADMIN'
    )
  end

  test "should get index when logged in" do
    sign_in @user
    get dashboard_url
    assert_response :success
  end

  test "should redirect to login when not logged in" do
    get dashboard_url
    assert_response :redirect
  end
end
