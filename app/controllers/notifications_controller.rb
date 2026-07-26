class NotificationsController < ApplicationController
  def index
    @notifications = policy_scope(Notification).order(createdAt: :desc).take(50)
  end

  def mark_as_read
    @notification = Notification.find(params[:id])
    authorize @notification, :update?
    
    if @notification.update(isRead: true)
      redirect_to notifications_path, notice: "Notification marked as read."
    else
      redirect_to notifications_path, alert: "Failed to update notification."
    end
  end

  def mark_all_as_read
    Notification.where(userId: current_user.id, isRead: false).update_all(isRead: true)
    redirect_to notifications_path, notice: "All notifications marked as read."
  end
end
