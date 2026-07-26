class EmployeeTraining < ApplicationRecord
  self.table_name = 'employee_trainings'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :course, class_name: 'Course', foreign_key: 'courseId'
  belongs_to :employee, class_name: 'Employee', foreign_key: 'employeeId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
