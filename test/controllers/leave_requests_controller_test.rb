require "test_helper"

class LeaveRequestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_leaves_#{suffix}@viamod.com",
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
      email: "employee_leaves_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-LV-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 20000.0,
      # Joining date set in past to satisfy Q2 balance credits
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
    
    @leave_request = LeaveRequest.create!(
      employeeId: @employee.id,
      leaveType: 'SICK',
      fromDate: '2026-07-10',
      toDate: '2026-07-10',
      totalDays: 1,
      reason: 'Fever',
      status: 'PENDING'
    )
  end

  test "should get index when logged in" do
    sign_in @employee_user
    get leave_requests_url
    assert_response :success
  end

  test "should get new when logged in" do
    sign_in @employee_user
    get new_leave_request_url
    assert_response :success
  end

  test "should get review when logged in as admin" do
    sign_in @admin
    get review_leave_requests_url
    assert_response :success
  end

  test "should approve leave request when logged in as admin" do
    sign_in @admin
    post approve_leave_request_url(@leave_request)
    assert_redirected_to review_leave_requests_url
    @leave_request.reload
    assert_equal 'APPROVED', @leave_request.status
  end

  test "should reject leave request when logged in as admin" do
    sign_in @admin
    post reject_leave_request_url(@leave_request), params: { rejected_reason: 'Not valid reason' }
    assert_redirected_to review_leave_requests_url
    @leave_request.reload
    assert_equal 'REJECTED', @leave_request.status
  end
end
