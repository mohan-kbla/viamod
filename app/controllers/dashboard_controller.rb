class DashboardController < ApplicationController
  def index
    # Fetch key statistics scoped automatically by user permissions
    @employees_count = policy_scope(Employee).count
    @pending_leaves_count = policy_scope(LeaveRequest).where(status: 'PENDING').count
    
    # Holidays are global
    @upcoming_holidays = Holiday.where("date >= ?", Date.today).order(date: :asc).limit(5)
    
    # User's current day attendance status
    if current_user.employee
      @today_attendance = Attendance.find_by(employeeId: current_user.employee.id, date: Date.today.to_s)
    end
  end
end
