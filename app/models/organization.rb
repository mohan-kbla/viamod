class Organization < ApplicationRecord
  self.table_name = 'organizations'
  self.primary_key = 'id'

  before_create :generate_uuid


  has_many :branchs, class_name: 'Branch', foreign_key: 'organizationId', dependent: :destroy
  has_many :departments, class_name: 'Department', foreign_key: 'organizationId', dependent: :destroy
  has_many :work_locations, class_name: 'WorkLocation', foreign_key: 'organizationId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
