class ImportClient < ApplicationRecord
  self.table_name = 'import_clients'
  self.primary_key = 'id'

  before_create :generate_uuid

  has_many :schemas, class_name: 'ImportSchema', foreign_key: 'clientId', dependent: :destroy
  has_many :jobs, class_name: 'ImportJob', foreign_key: 'clientId', dependent: :destroy
  has_many :records, class_name: 'ImportRecord', foreign_key: 'clientId', dependent: :destroy

  private
  
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
