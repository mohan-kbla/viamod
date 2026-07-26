class Course < ApplicationRecord
  self.table_name = 'courses'
  self.primary_key = 'id'

  before_create :generate_uuid


  has_many :employee_trainings, class_name: 'EmployeeTraining', foreign_key: 'courseId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
