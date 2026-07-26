class Department < ApplicationRecord
  self.table_name = 'departments'
  self.primary_key = 'id'

  before_create :generate_uuid

  def self.ransackable_attributes(auth_object = nil)
    ["name", "code"]
  end

  belongs_to :organization, class_name: 'Organization', foreign_key: 'organizationId'

  has_many :chats, class_name: 'Chat', foreign_key: 'departmentId', dependent: :destroy
  has_many :employees, class_name: 'Employee', foreign_key: 'departmentId', dependent: :destroy
  has_many :projects, class_name: 'Project', foreign_key: 'departmentId', dependent: :destroy
  has_many :shifts, class_name: 'Shift', foreign_key: 'departmentId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
