class PerformanceReviewsController < ApplicationController
  def index
    @reviews = policy_scope(PerformanceReview).includes(employee: :user).order(createdAt: :desc)
  end

  def new
    @review = PerformanceReview.new
    if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(current_user.role.to_s.upcase)
      @eligible_employees = Employee.includes(:user).all
    elsif current_user.employee
      @eligible_employees = Employee.where(managerId: current_user.employee.id).includes(:user)
    else
      @eligible_employees = []
    end
  end

  def create
    @review = PerformanceReview.new(review_params)
    @review.reviewerId = current_user.id
    @review.status = 'COMPLETED'
    @review.completedAt = Time.now

    authorize @review

    if @review.save
      redirect_to performance_reviews_path, notice: "Performance review recorded."
    else
      if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(current_user.role.to_s.upcase)
        @eligible_employees = Employee.includes(:user).all
      elsif current_user.employee
        @eligible_employees = Employee.where(managerId: current_user.employee.id).includes(:user)
      else
        @eligible_employees = []
      end
      render :new, status: :unprocessable_entity
    end
  end

  private

  def review_params
    params.require(:performance_review).permit(:employeeId, :rating, :period, :strengths, :improvements, :comments)
  end
end
