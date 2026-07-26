require "test_helper"

class AttendancesControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_attendance_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Admin',
      lastName: 'User',
      role: 'SUPER_ADMIN',
      status: 'ACTIVE'
    )
    
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    
    @employee_user = User.create!(
      email: "employee_attendance_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-ATT-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 20000.0,
      dateOfJoining: Date.today.to_s,
      employmentType: 'FULL_TIME'
    )
  end

  test "should get index when logged in" do
    sign_in @employee_user
    get attendances_url
    assert_response :success
  end

  test "should redirect check_in to login if not logged in" do
    post check_in_attendances_url
    assert_response :redirect
  end

  test "should check_in successfully when logged in" do
    sign_in @employee_user
    travel_to Date.new(2026, 7, 27) do
      post check_in_attendances_url, params: { latitude: 19.076, longitude: 72.877 }
      assert_redirected_to attendances_url
      assert_equal "Checked in successfully.", flash[:notice]
    end
  end

  test "should check_out successfully when logged in" do
    sign_in @employee_user
    travel_to Date.new(2026, 7, 27) do
      # Punch in first
      post check_in_attendances_url
      
      post check_out_attendances_url
      assert_redirected_to attendances_url
      assert_equal "Checked out successfully.", flash[:notice]
    end
  end

  test "should get report when logged in as admin" do
    sign_in @admin
    get report_attendances_url
    assert_response :success
  end
end
