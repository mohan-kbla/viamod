require "test_helper"

class PayslipMailerTest < ActionMailer::TestCase
  setup do
    suffix = SecureRandom.hex(3)
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    
    @user = User.create!(
      email: "tester_mailer_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Tester',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    @employee = Employee.create!(
      employeeId: "VIA-MAIL-#{suffix}",
      userId: @user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 15000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
    
    @payroll = Payroll.create!(
      employeeId: @employee.id,
      month: 7,
      year: 2026,
      basicSalary: 15000.0,
      hra: 6000.0,
      da: 1500.0,
      grossSalary: 22500.0,
      pf: 1800.0,
      esi: 0.0,
      tds: 0.0,
      professionalTax: 200.0,
      totalDeductions: 2000.0,
      netSalary: 20500.0,
      status: 'PROCESSED'
    )
  end

  test "payslip_email" do
    mail = PayslipMailer.payslip_email(@payroll)
    
    assert_equal "Payslip Generated for July 2026", mail.subject
    assert_equal [ @user.email ], mail.to
    assert_equal [ "no-reply@viamod.com" ], mail.from
    assert_match "Hi Tester", mail.html_part.body.decoded
    assert_match "₹20,500.00", mail.html_part.body.decoded
  end
end
