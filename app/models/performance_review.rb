class PerformanceReview < ApplicationRecord
  self.table_name = 'performance_reviews'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :employee, class_name: 'Employee', foreign_key: 'employeeId'
  belongs_to :reviewer, class_name: 'User', foreign_key: 'reviewerId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
