class AttendanceRegularizationsController < ApplicationController
  before_action :set_regularization, only: [:approve, :reject]

  def index
    # Load requests depending on role permissions
    if current_user.has_permission?('attendance', 'update')
      # Admins and HR see pending requests from their scope
      @regularizations = AttendanceRegularization.joins(employee: :user)
                                                 .where(status: 'PENDING')
                                                 .order(createdAt: :desc)
    else
      # Employees see their own history
      return redirect_to root_path, alert: "Employee record missing." unless current_user.employee
      @regularizations = AttendanceRegularization.where(employeeId: current_user.employee.id)
                                                 .order(createdAt: :desc)
    end
  end

  def new
    @regularization = AttendanceRegularization.new
  end

  def create
    return redirect_to root_path, alert: "Employee record missing." unless current_user.employee

    # Parse and construct the regularization attributes
    target_date = Date.parse(params[:attendance_regularization][:date])
    
    check_in_time = if params[:attendance_regularization][:check_in].present?
                      Time.zone.parse("#{params[:attendance_regularization][:date]} #{params[:attendance_regularization][:check_in]}")
                    end
                    
    check_out_time = if params[:attendance_regularization][:check_out].present?
                       Time.zone.parse("#{params[:attendance_regularization][:date]} #{params[:attendance_regularization][:check_out]}")
                     end

    @regularization = AttendanceRegularization.new(
      employeeId: current_user.employee.id,
      date: target_date.to_s,
      checkIn: check_in_time,
      checkOut: check_out_time,
      reason: params[:attendance_regularization][:reason],
      status: 'PENDING'
    )

    if @regularization.save
      redirect_to attendance_regularizations_path, notice: "Regularization request submitted."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def approve
    authorize @regularization, :update?
    
    AttendanceRegularization.transaction do
      @regularization.update!(
        status: 'APPROVED',
        approvedBy: current_user.employee&.id || current_user.id,
        approvedAt: Time.now
      )

      # Upsert attendance record based on regularization values
      work_hours = 0.0
      if @regularization.checkIn && @regularization.checkOut
        work_hours = ((@regularization.checkOut - @regularization.checkIn) / 3600.0).round(2)
      end

      evaluation = AttendanceManager.evaluate_status(@regularization.employeeId, @regularization.date.to_date, work_hours)

      attendance = Attendance.find_or_initialize_by(
        employeeId: @regularization.employeeId,
        date: @regularization.date
      )
      
      attendance.update!(
        checkIn: @regularization.checkIn,
        checkOut: @regularization.checkOut,
        workHours: work_hours,
        status: evaluation[:status],
        notes: "Regularized: #{@regularization.reason}",
        source: 'REGULARIZATION'
      )
    end

    redirect_to attendance_regularizations_path, notice: "Regularization request approved."
  end

  def reject
    authorize @regularization, :update?
    
    @regularization.update!(
      status: 'REJECTED',
      approvedBy: current_user.employee&.id || current_user.id,
      approvedAt: Time.now,
      rejectedReason: params[:rejected_reason]
    )

    redirect_to attendance_regularizations_path, notice: "Regularization request rejected."
  end

  private

  def set_regularization
    @regularization = AttendanceRegularization.find(params[:id])
  end
end
