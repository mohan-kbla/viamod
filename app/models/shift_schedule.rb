class ShiftSchedule < ApplicationRecord
  self.table_name = 'shift_schedules'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :employee, class_name: 'Employee', foreign_key: 'employeeId'
  belongs_to :shift, class_name: 'Shift', foreign_key: 'shiftId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
