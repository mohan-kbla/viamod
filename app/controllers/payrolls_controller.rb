class PayrollsController < ApplicationController
  before_action :set_payroll, only: [:show, :mark_as_paid]

  def index
    # Load request parameters or default to current month/year
    @month = params[:month].present? ? params[:month].to_i : Date.today.month
    @year = params[:year].present? ? params[:year].to_i : Date.today.year

    if current_user.has_permission?('payroll', 'read')
      # Admin view: Load aggregate stats and all processed payroll records
      @stats = PayrollManager.get_stats(@month, @year)
      @payrolls = Payroll.where(month: @month, year: @year)
                         .includes(employee: [:user, :department, :branch])
                         .joins(employee: :user)
                         .order('users.firstName')
    else
      # Employee view: Load user's personal history
      return redirect_to root_path, alert: "Your account is not linked to an employee profile." unless current_user.employee
      
      @payrolls = Payroll.where(employeeId: current_user.employee.id)
                         .includes(employee: [:user, :department, :branch])
                         .order(year: :desc, month: :desc)
    end
  end

  def show
    authorize @payroll, :show?
    
    # Details for visual rendering
    @employee = @payroll.employee
    @user = @employee.user
    @month_names = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
  end

  def create
    # Generate payroll (queued in background)
    authorize Payroll, :create?
    
    month = params[:month].to_i
    year = params[:year].to_i
    
    if month.between?(1, 12) && year > 2000
      GeneratePayrollJob.perform_later(month, year)
      redirect_to payrolls_path(month: month, year: year), notice: "Payroll generation has been queued in the background."
    else
      redirect_to payrolls_path, alert: "Invalid month or year parameters."
    end
  end

  def mark_as_paid
    authorize @payroll, :update?
    
    PayrollManager.mark_as_paid(@payroll.id)
    redirect_to payrolls_path(month: @payroll.month, year: @payroll.year), notice: "Payroll record marked as PAID."
  end

  private

  def set_payroll
    @payroll = Payroll.find(params[:id])
  end
end
