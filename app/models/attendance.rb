class Attendance < ApplicationRecord
  self.table_name = 'attendance'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :employee, class_name: 'Employee', foreign_key: 'employeeId'

  has_many :attendance_logs, class_name: 'AttendanceLog', foreign_key: 'attendanceId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
