class TaskCommentsController < ApplicationController
  before_action :set_task, only: [:create]
  before_action :set_comment, only: [:destroy]

  def create
    @comment = @task.comments.build(comment_params)
    @comment.userId = current_user.id
    @comment.mentions = "[]"
    @comment.attachments = "[]"

    if @comment.save
      # Log commented action in task history
      TaskHistory.create!(
        taskId: @task.id,
        userId: current_user.id,
        action: 'COMMENTED',
        newValue: 'Added a comment'
      )
      redirect_to task_path(@task), notice: "Comment added successfully."
    else
      redirect_to task_path(@task), alert: "Failed to add comment."
    end
  end

  def destroy
    task = @comment.task
    
    # Restrict deletion to owner or super_admin
    if @comment.userId == current_user.id || current_user.role.to_s.upcase == 'SUPER_ADMIN'
      @comment.destroy
      redirect_to task_path(task), notice: "Comment deleted successfully."
    else
      redirect_to task_path(task), alert: "You are not authorized to delete this comment."
    end
  end

  private

  def set_task
    @task = Task.find(params[:task_id])
  end

  def set_comment
    @comment = TaskComment.find(params[:id])
  end

  def comment_params
    params.require(:task_comment).permit(:content)
  end
end
