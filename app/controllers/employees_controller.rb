class EmployeesController < ApplicationController
  before_action :set_employee, only: [:show, :edit, :update, :destroy]

  def index
    # Filter out archived employees by default
    base_scope = policy_scope(Employee).where(isArchived: [false, nil])
    
    # Initialize Ransack search query
    @q = base_scope.ransack(params[:q])
    @employees = @q.result.includes(:user, :department, :branch).page(params[:page]).per(15)
    
    # Dropdowns for search form filtering
    @departments = Department.order(:name)
    @branches = Branch.order(:name)
  end

  def show
    authorize @employee
    
    # Load profile sections
    @user = @employee.user
    @documents = @employee.employee_documents.order(createdAt: :desc)
    @asset_assignments = @employee.asset_assignments.includes(:asset)
    @educations = @employee.employee_educations.order(passingYear: :desc)
    @experiences = @employee.employee_experiences.order(createdAt: :desc)
  end

  def new
    @employee = Employee.new
    @employee.build_user # Build associated user account fields
    authorize @employee
    
    @departments = Department.order(:name)
    @branches = Branch.order(:name)
  end

  def create
    @employee = Employee.new(employee_params)
    authorize @employee

    # Resolve manager reporting name helper if managerId is present
    if params[:employee][:managerId].present?
      mgr = Employee.find_by(id: params[:employee][:managerId])
      @employee.reportingTo = "#{mgr.user.firstName} #{mgr.user.lastName}" if mgr
    end

    if @employee.save
      redirect_to employee_path(@employee), notice: "Employee profile created successfully."
    else
      @departments = Department.order(:name)
      @branches = Branch.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @employee
    @departments = Department.order(:name)
    @branches = Branch.order(:name)
  end

  def update
    authorize @employee

    if params[:employee][:managerId].present?
      mgr = Employee.find_by(id: params[:employee][:managerId])
      @employee.reportingTo = "#{mgr.user.firstName} #{mgr.user.lastName}" if mgr
    end

    if @employee.update(employee_params)
      redirect_to employee_path(@employee), notice: "Employee profile updated successfully."
    else
      @departments = Department.order(:name)
      @branches = Branch.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @employee
    # Soft delete: mark as archived
    if @employee.update(isArchived: true)
      redirect_to employees_path, notice: "Employee archived successfully."
    else
      redirect_to employees_path, alert: "Failed to archive employee."
    end
  end

  private

  def set_employee
    @employee = Employee.find(params[:id])
  end

  def employee_params
    params.require(:employee).permit(
      :employeeId, :departmentId, :branchId, :designation, :salary, :dateOfJoining, :employmentType, :managerId,
      :panNumber, :aadharNumber, :pfNumber, :esiNumber, :bankAccount, :bankIfsc, :bankName,
      :probationEndDate, :confirmationDate, :noticePeriod, :gender, :maritalStatus, :bloodGroup, :nationality,
      user_attributes: [:id, :email, :password, :firstName, :lastName, :phone, :role, :status]
    )
  end
end
