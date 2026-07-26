class TasksController < ApplicationController
  before_action :set_task, only: [:show, :edit, :update, :destroy, :update_status]
  before_action :set_options, only: [:new, :create, :edit, :update]

  def index
    # Standard employee or admin scopes resolved by Pundit
    @q = policy_scope(Task).ransack(params[:q])
    @tasks = @q.result.includes(:assignee, :reporter, :project).order(createdAt: :desc)
    
    # Pre-load select options for index filters
    @employees = Employee.includes(:user).all
    @projects = Project.order(:name)
  end

  def show
    authorize @task
    @comments = @task.comments.includes(:user).order(createdAt: :asc)
    @history = @task.history.includes(:user).order(createdAt: :desc)
    @new_comment = TaskComment.new
  end

  def new
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)
    @task.reporterId = current_user.employee&.id
    @task.status ||= 'To Do'
    @task.type ||= 'TASK'

    # Safe parse tags/attachments defaults
    @task.labels = "[]"
    @task.attachments = "[]"

    if @task.save
      # Tag employees if provided
      if params[:task][:tagged_employee_ids].present?
        @task.tagged_employee_ids = params[:task][:tagged_employee_ids].reject(&:blank?)
      end

      # Create CREATED history log
      TaskHistory.create!(
        taskId: @task.id,
        userId: current_user.id,
        action: 'CREATED',
        newValue: 'Task created'
      )

      # Log ASSIGNED history log if assignee is set
      if @task.assigneeId.present?
        TaskHistory.create!(
          taskId: @task.id,
          userId: current_user.id,
          action: 'ASSIGNED',
          newValue: @task.assigneeId
        )
      end

      redirect_to task_path(@task), notice: "Task was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @task
  end

  def update
    authorize @task
    
    old_status = @task.status
    old_assignee = @task.assigneeId
    old_priority = @task.priority

    Task.transaction do
      if @task.update(task_params)
        # Update tagged employees
        if params[:task][:tagged_employee_ids].present?
          @task.tagged_employee_ids = params[:task][:tagged_employee_ids].reject(&:blank?)
        else
          @task.tagged_employees.clear
        end

        # Audit changes to TaskHistory
        if @task.status != old_status
          TaskHistory.create!(
            taskId: @task.id,
            userId: current_user.id,
            action: 'STATUS_CHANGED',
            oldValue: old_status,
            newValue: @task.status
          )
        end

        if @task.assigneeId != old_assignee
          TaskHistory.create!(
            taskId: @task.id,
            userId: current_user.id,
            action: 'ASSIGNED',
            oldValue: old_assignee,
            newValue: @task.assigneeId
          )
        end

        if @task.priority != old_priority
          TaskHistory.create!(
            taskId: @task.id,
            userId: current_user.id,
            action: 'PRIORITY_CHANGED',
            oldValue: old_priority,
            newValue: @task.priority
          )
        end

        redirect_to task_path(@task), notice: "Task was successfully updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end
  end

  def update_status
    authorize @task, :update?
    
    old_status = @task.status
    new_status = params[:status]

    if @task.update(status: new_status)
      TaskHistory.create!(
        taskId: @task.id,
        userId: current_user.id,
        action: 'STATUS_CHANGED',
        oldValue: old_status,
        newValue: new_status
      )
      redirect_to task_path(@task), notice: "Task status updated to #{new_status}."
    else
      redirect_to task_path(@task), alert: "Failed to update task status."
    end
  end

  def destroy
    authorize @task
    @task.destroy
    redirect_to tasks_path, notice: "Task was successfully deleted."
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def set_options
    @employees = Employee.includes(:user).all
    @projects = Project.order(:name)
    @departments = Department.order(:name)
  end

  def task_params
    params.require(:task).permit(:title, :description, :type, :priority, :status, :assigneeId, :departmentId, :projectId, :dueDate, :estimatedHours)
  end
end
