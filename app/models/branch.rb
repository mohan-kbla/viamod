class Branch < ApplicationRecord
  self.table_name = 'branches'
  self.primary_key = 'id'

  before_create :generate_uuid

  def self.ransackable_attributes(auth_object = nil)
    ["name", "code"]
  end

  belongs_to :organization, class_name: 'Organization', foreign_key: 'organizationId'

  has_many :attendance_devices, class_name: 'AttendanceDevice', foreign_key: 'branchId', dependent: :destroy
  has_many :employees, class_name: 'Employee', foreign_key: 'branchId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
