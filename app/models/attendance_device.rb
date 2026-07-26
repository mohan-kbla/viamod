class AttendanceDevice < ApplicationRecord
  self.table_name = 'attendance_devices'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :branch, class_name: 'Branch', foreign_key: 'branchId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
