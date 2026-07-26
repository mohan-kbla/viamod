class TaskComment < ApplicationRecord
  self.table_name = 'task_comments'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :task, class_name: 'Task', foreign_key: 'taskId'
  belongs_to :user, class_name: 'User', foreign_key: 'userId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
