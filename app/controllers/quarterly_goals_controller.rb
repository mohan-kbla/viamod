class QuarterlyGoalsController < ApplicationController
  before_action :set_goal, only: [:edit, :update, :submit_review, :review]

  def index
    @goals = policy_scope(QuarterlyGoal).includes(employee: :user).order(createdAt: :desc)
  end

  def new
    @goal = QuarterlyGoal.new
  end

  def create
    unless current_user.employee
      redirect_to quarterly_goals_path, alert: "Your account must be linked to an employee profile to create goals."
      return
    end

    @goal = QuarterlyGoal.new(goal_params)
    @goal.employeeId = current_user.employee.id
    @goal.status = 'DRAFT'

    if @goal.save
      redirect_to quarterly_goals_path, notice: "Quarterly goal created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @goal
  end

  def update
    authorize @goal
    if @goal.update(goal_params)
      redirect_to quarterly_goals_path, notice: "Goal updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def submit_review
    authorize @goal
    
    # Submitting achievements and comments for review
    if @goal.update(
      achievementStatus: params[:quarterly_goal][:achievementStatus],
      employeeComment: params[:quarterly_goal][:employeeComment],
      status: 'SUBMITTED_FOR_REVIEW'
    )
      redirect_to quarterly_goals_path, notice: "Goal submitted for review."
    else
      redirect_to quarterly_goals_path, alert: "Failed to submit goal for review."
    end
  end

  def review
    authorize @goal
    
    # Manager or Admin approval/rejection
    if @goal.update(
      managerComment: params[:quarterly_goal][:managerComment],
      status: params[:quarterly_goal][:status] # APPROVED or REJECTED
    )
      redirect_to quarterly_goals_path, notice: "Goal review recorded."
    else
      redirect_to quarterly_goals_path, alert: "Failed to submit review."
    end
  end

  private

  def set_goal
    @goal = QuarterlyGoal.find(params[:id])
  end

  def goal_params
    params.require(:quarterly_goal).permit(:title, :description, :period)
  end
end
