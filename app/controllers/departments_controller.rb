class DepartmentsController < ApplicationController
  before_action :set_department, only: [:show, :edit, :update, :destroy]

  def index
    @departments = policy_scope(Department).includes(:organization).order(:name)
  end

  def show
    authorize @department
    @employees = @department.employees.where(isArchived: [false, nil]).includes(:user)
  end

  def new
    @department = Department.new
    # Auto-link to first organization for local seed
    @department.organizationId = Organization.first&.id
    authorize @department
  end

  def create
    @department = Department.new(department_params)
    @department.organizationId ||= Organization.first&.id
    authorize @department

    if @department.save
      redirect_to departments_path, notice: "Department created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @department
  end

  def update
    authorize @department
    if @department.update(department_params)
      redirect_to departments_path, notice: "Department updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @department
    if @department.employees.where(isArchived: [false, nil]).any?
      redirect_to departments_path, alert: "Cannot delete department because it contains active employees."
    else
      @department.destroy
      redirect_to departments_path, notice: "Department deleted successfully."
    end
  end

  private

  def set_department
    @department = Department.find(params[:id])
  end

  def department_params
    params.require(:department).permit(:name, :code, :organizationId)
  end
end
