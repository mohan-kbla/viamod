require "test_helper"

class AttendanceRegularizationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_reg_#{suffix}@viamod.com",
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
      email: "employee_reg_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-REG-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 20000.0,
      dateOfJoining: Date.today.to_s,
      employmentType: 'FULL_TIME'
    )
    
    @regularization = AttendanceRegularization.create!(
      employeeId: @employee.id,
      date: '2026-07-20',
      checkIn: '2026-07-20 09:00:00',
      checkOut: '2026-07-20 18:00:00',
      reason: 'Forgot card',
      status: 'PENDING'
    )
  end

  test "should get index when logged in as employee" do
    sign_in @employee_user
    get attendance_regularizations_url
    assert_response :success
  end

  test "should get index when logged in as admin" do
    sign_in @admin
    get attendance_regularizations_url
    assert_response :success
  end

  test "should get new when logged in as employee" do
    sign_in @employee_user
    get new_attendance_regularization_url
    assert_response :success
  end

  test "should approve regularization when logged in as admin" do
    sign_in @admin
    post approve_attendance_regularization_url(@regularization)
    assert_redirected_to attendance_regularizations_url
    @regularization.reload
    assert_equal 'APPROVED', @regularization.status
  end
end
