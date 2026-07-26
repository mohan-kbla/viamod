require "test_helper"

class EmployeesControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_test_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Admin',
      lastName: 'Test',
      role: 'SUPER_ADMIN'
    )
    
    # Create a test organization, branch, and department first
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    
    @employee_user = User.create!(
      email: "emp_test_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'Test',
      role: 'EMPLOYEE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-TEST-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 30000.0,
      dateOfJoining: Date.today.to_s,
      employmentType: 'FULL_TIME'
    )
    
    sign_in @admin
  end

  test "should get index" do
    get employees_url
    assert_response :success
  end

  test "should get new" do
    get new_employee_url
    assert_response :success
  end

  test "should get show" do
    get employee_url(@employee)
    assert_response :success
  end

  test "should get edit" do
    get edit_employee_url(@employee)
    assert_response :success
  end
end
