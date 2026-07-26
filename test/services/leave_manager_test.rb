require "test_helper"

class LeaveManagerTest < ActiveSupport::TestCase
  setup do
    suffix = SecureRandom.hex(3)
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    @user = User.create!(
      email: "leave_tester_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Tester',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    # Joining date is set to April 1st, 2026 to ensure eligibility for Q2 (July-Sep 2026)
    @employee = Employee.create!(
      employeeId: "VIA-TEST-LV-#{suffix}",
      userId: @user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 20000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
  end

  test "get_quarter_info resolves fiscal quarters starting in April" do
    may_date = Date.new(2026, 5, 15)
    res = LeaveManager.get_quarter_info(may_date)
    assert_equal 1, res[:quarter]
    assert_equal 2026, res[:year]

    feb_date = Date.new(2027, 2, 10)
    res = LeaveManager.get_quarter_info(feb_date)
    assert_equal 4, res[:quarter]
    assert_equal 2026, res[:year]
  end

  test "ensure_quarterly_balances credits 1 day per type for eligible employee" do
    # Verify balances for Q2 (July-Sep 2026)
    LeaveManager.ensure_quarterly_balances(@employee.id, 2, 2026)
    
    sick_bal = LeaveBalance.find_by(employeeId: @employee.id, leaveType: 'SICK', quarter: 2, year: 2026)
    assert_not_nil sick_bal
    assert_equal 1, sick_bal.credited
    assert_equal 0, sick_bal.used
  end

  test "validate_application blocks future sick leaves" do
    future_date = Date.tomorrow
    assert_raises(StandardError) do
      LeaveManager.validate_application(@employee.id, 'SICK', future_date, future_date, 1)
    end
  end

  test "approve deducts leave request days from balance" do
    LeaveManager.ensure_quarterly_balances(@employee.id, 2, 2026)
    
    request = LeaveRequest.create!(
      employeeId: @employee.id,
      leaveType: 'SICK',
      fromDate: '2026-07-10',
      toDate: '2026-07-10',
      totalDays: 1,
      reason: 'Fever',
      status: 'PENDING'
    )

    LeaveManager.approve(request.id, @user.id)
    
    request.reload
    assert_equal 'APPROVED', request.status
    
    bal = LeaveBalance.find_by(employeeId: @employee.id, leaveType: 'SICK', quarter: 2, year: 2026)
    assert_equal 1, bal.used
  end
end
