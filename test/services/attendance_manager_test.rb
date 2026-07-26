require "test_helper"

class AttendanceManagerTest < ActiveSupport::TestCase
  setup do
    suffix = SecureRandom.hex(3)
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    @user = User.create!(
      email: "attendance_tester_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Tester',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    @employee = Employee.create!(
      employeeId: "VIA-TEST-ATT-#{suffix}",
      userId: @user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 20000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
  end

  test "evaluate_status returns Weekly Off on weekends" do
    saturday = Date.new(2026, 7, 25) # July 25, 2026 is Saturday
    res = AttendanceManager.evaluate_status(@employee.id, saturday, 8.0)
    assert_equal 'HOLIDAY', res[:status]
    assert_match 'Weekly off', res[:notes]
  end

  test "check_in creates attendance record and log" do
    # Travel to a Monday to avoid weekend weekly off check
    travel_to Date.new(2026, 7, 27) do
      assert_difference -> { Attendance.count } => 1, -> { AttendanceLog.count } => 1 do
        AttendanceManager.check_in(@employee.id)
      end
      
      attendance = Attendance.find_by(employeeId: @employee.id, date: Date.today)
      assert_not_nil attendance
      assert_equal 'PRESENT', attendance.status
    end
  end

  test "check_out updates checkOut, total hours, and evaluates status" do
    # Travel to a Monday to avoid weekend weekly off check
    travel_to Date.new(2026, 7, 27) do
      attendance = AttendanceManager.check_in(@employee.id)
      
      # Simulate a check-in time 8 hours ago
      log = AttendanceLog.find_by(attendanceId: attendance.id, checkOut: nil)
      log.update!(checkIn: 8.hours.ago)

      AttendanceManager.check_out(@employee.id)
      
      attendance.reload
      assert_not_nil attendance.checkOut
      assert_in_delta 8.0, attendance.workHours, 0.1
      assert_equal 'PRESENT', attendance.status
    end
  end
end
