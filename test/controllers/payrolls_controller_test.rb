require "test_helper"

class PayrollsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_payroll_#{suffix}@viamod.com",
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
      email: "employee_payroll_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-PAY-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 15000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
    
    # Generate one record for testing index/show
    PayrollManager.generate(7, 2026)
    @payroll = Payroll.find_by!(employeeId: @employee.id, month: 7, year: 2026)
  end

  test "should get index when logged in as employee" do
    sign_in @employee_user
    get payrolls_url
    assert_response :success
  end

  test "should get index when logged in as admin" do
    sign_in @admin
    get payrolls_url
    assert_response :success
  end

  test "should show payslip when logged in as employee" do
    sign_in @employee_user
    get payroll_url(@payroll)
    assert_response :success
  end

  test "should queue payroll generate when logged in as admin" do
    sign_in @admin
    assert_enqueued_with(job: GeneratePayrollJob) do
      post payrolls_url, params: { month: 8, year: 2026 }
    end
    assert_redirected_to payrolls_url(month: 8, year: 2026)
  end

  test "should mark paid when logged in as admin" do
    sign_in @admin
    post mark_as_paid_payroll_url(@payroll)
    assert_redirected_to payrolls_url(month: 7, year: 2026)
    @payroll.reload
    assert_equal 'PAID', @payroll.status
  end
end
