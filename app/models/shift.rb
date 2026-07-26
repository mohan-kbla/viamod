class Shift < ApplicationRecord
  self.table_name = 'shifts'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :department, class_name: 'Department', foreign_key: 'departmentId', optional: true

  has_many :shift_schedules, class_name: 'ShiftSchedule', foreign_key: 'shiftId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
