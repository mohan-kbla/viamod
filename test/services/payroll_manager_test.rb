require "test_helper"

class PayrollManagerTest < ActiveSupport::TestCase
  setup do
    suffix = SecureRandom.hex(3)
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    
    # Standard employee user (Gross = 15000 + 6000 + 1500 = 22500 -> ESI = 0, TDS = 0)
    @user = User.create!(
      email: "tester_pay_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Tester',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    @employee = Employee.create!(
      employeeId: "VIA-PAY-#{suffix}",
      userId: @user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 15000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
  end

  test "generate computes correct salary components" do
    active_employees_count = Employee.joins(:user).where(dateOfExit: nil).count
    assert_difference -> { Payroll.count } => active_employees_count do
      PayrollManager.generate(7, 2026)
    end

    payroll = Payroll.find_by(employeeId: @employee.id, month: 7, year: 2026)
    assert_not_nil payroll
    assert_equal 15000.0, payroll.basicSalary.to_f
    assert_equal 6000.0, payroll.hra.to_f # 40% of basic
    assert_equal 1500.0, payroll.da.to_f # 10% of basic
    assert_equal 22500.0, payroll.grossSalary.to_f # basic + hra + da
    
    assert_equal 1800.0, payroll.pf.to_f # 12% of basic
    assert_equal 0.0, payroll.esi.to_f # gross 22500 >= 21000 -> 0
    assert_equal 0.0, payroll.tds.to_f # gross 22500 <= 50000 -> 0
    assert_equal 200.0, payroll.professionalTax.to_f # professional tax flat 200
    
    assert_equal 2000.0, payroll.totalDeductions.to_f # pf(1800) + pt(200)
    assert_equal 20500.0, payroll.netSalary.to_f # gross(22500) - deductions(2000)
    assert_equal 'PROCESSED', payroll.status
  end

  test "mark_as_paid transitions status and sets paidAt timestamp" do
    PayrollManager.generate(7, 2026)
    payroll = Payroll.find_by!(employeeId: @employee.id, month: 7, year: 2026)
    
    assert_nil payroll.paidAt

    PayrollManager.mark_as_paid(payroll.id)
    
    payroll.reload
    assert_equal 'PAID', payroll.status
    assert_not_nil payroll.paidAt
  end
end
