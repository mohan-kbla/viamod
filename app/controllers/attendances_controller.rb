class AttendancesController < ApplicationController
  before_action :set_employee, only: [:index, :check_in, :check_out]

  def index
    # Redirect if current user is not linked to an employee profile (e.g. system admins without employee records)
    unless @employee
      redirect_to root_path, alert: "Your account is not linked to an employee profile. Attendance logging is disabled."
      return
    end

    # Retrieve today's attendance header and open log status
    @today_attendance = Attendance.find_by(employeeId: @employee.id, date: Date.today)
    @open_log = AttendanceLog.find_by(attendanceId: @today_attendance&.id, checkOut: nil) if @today_attendance

    # Retrieve past logs for dashboard display
    @my_logs = Attendance.where(employeeId: @employee.id).order(date: :desc).limit(30)
  end

  def check_in
    if @employee
      AttendanceManager.check_in(
        @employee.id,
        params[:latitude],
        params[:longitude],
        params[:source] || 'web'
      )
      redirect_to attendances_path, notice: "Checked in successfully."
    else
      redirect_to root_path, alert: "Failed to locate employee record."
    end
  end

  def check_out
    if @employee
      AttendanceManager.check_out(@employee.id)
      redirect_to attendances_path, notice: "Checked out successfully."
    else
      redirect_to root_path, alert: "Failed to locate employee record."
    end
  end

  def report
    # Scoped admin view of today's attendance logs
    authorize Attendance, :report?
    
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    base_scope = policy_scope(Attendance).where(date: @date).includes(employee: [:user, :department, :branch])
    
    # Filter by branch if requested
    if params[:branch_id].present?
      base_scope = base_scope.joins(:employee).where(employees: { branchId: params[:branch_id] })
    end
    
    @attendances = base_scope.order('users.firstName')
    @branches = Branch.order(:name)
  end

  private

  def set_employee
    @employee = current_user.employee
  end
end
