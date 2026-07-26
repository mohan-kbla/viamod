class WorkLocation < ApplicationRecord
  self.table_name = 'work_locations'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :organization, class_name: 'Organization', foreign_key: 'organizationId'

  has_many :employees, class_name: 'Employee', foreign_key: 'workLocationId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
