class QuarterlyGoal < ApplicationRecord
  self.table_name = 'quarterly_goals'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :employee, class_name: 'Employee', foreign_key: 'employeeId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
