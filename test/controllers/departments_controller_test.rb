require "test_helper"

class DepartmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_test_dept_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Admin',
      lastName: 'Test',
      role: 'SUPER_ADMIN'
    )
    
    @org = Organization.create!(name: "Test Org Dept #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    
    sign_in @admin
  end

  test "should get index" do
    get departments_url
    assert_response :success
  end

  test "should get new" do
    get new_department_url
    assert_response :success
  end

  test "should get show" do
    get department_url(@dept)
    assert_response :success
  end

  test "should get edit" do
    get edit_department_url(@dept)
    assert_response :success
  end
end
