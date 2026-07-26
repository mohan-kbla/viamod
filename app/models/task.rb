class Task < ApplicationRecord
  self.table_name = 'tasks'
  self.primary_key = 'id'

  before_validation :assign_task_id, on: :create
  before_create :generate_uuid

  belongs_to :assignee, class_name: 'Employee', foreign_key: 'assigneeId', optional: true
  belongs_to :reporter, class_name: 'Employee', foreign_key: 'reporterId', optional: true
  belongs_to :project, class_name: 'Project', foreign_key: 'projectId', optional: true
  belongs_to :department, class_name: 'Department', foreign_key: 'departmentId', optional: true

  has_and_belongs_to_many :tagged_employees,
                          class_name: 'Employee',
                          join_table: '_tasktaggedemployees',
                          foreign_key: 'B',
                          association_foreign_key: 'A'

  has_many :comments, class_name: 'TaskComment', foreign_key: 'taskId', dependent: :destroy
  has_many :history, class_name: 'TaskHistory', foreign_key: 'taskId', dependent: :destroy

  # Searchable via Ransack
  def self.ransackable_attributes(auth_object = nil)
    ["title", "taskId", "status", "priority", "type", "dueDate", "createdAt", "assigneeId", "projectId"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["assignee", "reporter", "project", "department"]
  end

  private

  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end

  def assign_task_id
    if self.taskId.blank?
      last_task = Task.order(createdAt: :desc).first
      if last_task && last_task.taskId =~ /TSK-(\d+)/
        self.taskId = "TSK-#{$1.to_i + 1}"
      else
        self.taskId = "TSK-100"
      end
    end
  end
end
