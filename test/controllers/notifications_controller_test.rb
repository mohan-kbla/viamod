require "test_helper"

class NotificationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @user = User.create!(
      email: "user_notif_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Alert',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @notification = Notification.create!(
      userId: @user.id,
      title: "New Task Assigned",
      message: "Priority High",
      type: "info",
      isRead: false
    )
  end

  test "should get index when logged in" do
    sign_in @user
    get notifications_url
    assert_response :success
  end

  test "should mark notification as read" do
    sign_in @user
    patch mark_as_read_notification_url(@notification)
    assert_redirected_to notifications_url
    @notification.reload
    assert @notification.isRead
  end

  test "should mark all notifications as read" do
    sign_in @user
    post mark_all_as_read_notifications_url
    assert_redirected_to notifications_url
    @notification.reload
    assert @notification.isRead
  end
end
