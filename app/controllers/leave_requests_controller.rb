class LeaveRequestsController < ApplicationController
  before_action :set_leave_request, only: [:approve, :reject, :cancel, :approve_cancellation, :reject_cancellation]

  def index
    unless current_user.employee
      redirect_to root_path, alert: "Your account is not linked to an employee profile."
      return
    end

    # Retrieve current balances and history
    @balances = LeaveManager.get_balances(current_user.employee.id)
    @my_leaves = LeaveRequest.where(employeeId: current_user.employee.id).order(createdAt: :desc)
  end

  def new
    @leave_request = LeaveRequest.new
  end

  def create
    unless current_user.employee
      redirect_to root_path, alert: "Employee record missing."
      return
    end

    from_date = Date.parse(params[:leave_request][:fromDate])
    to_date = Date.parse(params[:leave_request][:toDate])
    total_days = (to_date - from_date).to_i + 1

    @leave_request = LeaveRequest.new(
      employeeId: current_user.employee.id,
      leaveType: params[:leave_request][:leaveType],
      fromDate: from_date.to_s,
      toDate: to_date.to_s,
      totalDays: total_days,
      reason: params[:leave_request][:reason],
      status: 'PENDING'
    )

    # Validate leave allocation and balance constraints
    begin
      LeaveManager.validate_application(
        current_user.employee.id,
        @leave_request.leaveType,
        from_date,
        to_date,
        total_days
      )
    rescue StandardError => e
      @leave_request.errors.add(:base, e.message)
      render :new, status: :unprocessable_entity
      return
    end

    if @leave_request.save
      redirect_to leave_requests_path, notice: "Leave application submitted successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def review
    # Admin/HR dashboard to manage leave requests and cancellation requests
    authorize LeaveRequest, :review?
    
    @pending_leaves = LeaveRequest.where(status: 'PENDING')
                                   .includes(employee: :user)
                                   .order(createdAt: :desc)
                                   
    @cancellation_requests = LeaveRequest.where(status: 'CANCELLATION_REQUESTED')
                                          .includes(employee: :user)
                                          .order(createdAt: :desc)
  end

  def approve
    authorize @leave_request, :update?
    begin
      LeaveManager.approve(@leave_request.id, current_user.id)
      redirect_to review_leave_requests_path, notice: "Leave request approved."
    rescue StandardError => e
      redirect_to review_leave_requests_path, alert: e.message
    end
  end

  def reject
    authorize @leave_request, :update?
    @leave_request.update!(
      status: 'REJECTED',
      rejectedReason: params[:rejected_reason],
      approvedBy: current_user.id,
      approvedAt: Time.now
    )
    redirect_to review_leave_requests_path, notice: "Leave request rejected."
  end

  def cancel
    authorize @leave_request, :cancel?
    
    if @leave_request.status == 'PENDING'
      @leave_request.update!(status: 'CANCELLED')
      redirect_to leave_requests_path, notice: "Leave request cancelled."
    elsif @leave_request.status == 'APPROVED'
      @leave_request.update!(status: 'CANCELLATION_REQUESTED')
      redirect_to leave_requests_path, notice: "Cancellation approval request submitted."
    else
      redirect_to leave_requests_path, alert: "Leave request cannot be cancelled."
    end
  end

  def approve_cancellation
    authorize @leave_request, :update?
    begin
      LeaveManager.approve_cancellation(@leave_request.id, current_user.id)
      redirect_to review_leave_requests_path, notice: "Leave cancellation approved and balance refunded."
    rescue StandardError => e
      redirect_to review_leave_requests_path, alert: e.message
    end
  end

  def reject_cancellation
    authorize @leave_request, :update?
    # Revert status to APPROVED
    @leave_request.update!(status: 'APPROVED')
    redirect_to review_leave_requests_path, notice: "Leave cancellation request rejected. Leave remains approved."
  end

  private

  def set_leave_request
    @leave_request = LeaveRequest.find(params[:id])
  end
end
