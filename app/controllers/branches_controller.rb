class BranchesController < ApplicationController
  before_action :set_branch, only: [:show, :edit, :update, :destroy]

  def index
    @branches = policy_scope(Branch).includes(:organization).order(:name)
  end

  def show
    authorize @branch
    @employees = @branch.employees.where(isArchived: [false, nil]).includes(:user)
  end

  def new
    @branch = Branch.new
    @branch.organizationId = Organization.first&.id
    authorize @branch
  end

  def create
    @branch = Branch.new(branch_params)
    @branch.organizationId ||= Organization.first&.id
    authorize @branch

    if @branch.save
      redirect_to branches_path, notice: "Branch created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @branch
  end

  def update
    authorize @branch
    if @branch.update(branch_params)
      redirect_to branches_path, notice: "Branch updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @branch
    if @branch.employees.where(isArchived: [false, nil]).any?
      redirect_to branches_path, alert: "Cannot delete branch because it contains active employees."
    else
      @branch.destroy
      redirect_to branches_path, notice: "Branch deleted successfully."
    end
  end

  private

  def set_branch
    @branch = Branch.find(params[:id])
  end

  def branch_params
    params.require(:branch).permit(:name, :code, :city, :state, :organizationId)
  end
end
