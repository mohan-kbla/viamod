class Designation < ApplicationRecord
  self.table_name = 'designations'
  self.primary_key = 'id'

  before_create :generate_uuid


  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
