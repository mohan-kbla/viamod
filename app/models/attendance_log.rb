class AttendanceLog < ApplicationRecord
  self.table_name = 'attendance_logs'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :attendance, class_name: 'Attendance', foreign_key: 'attendanceId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
