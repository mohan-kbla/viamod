class ImportSchema < ApplicationRecord
  self.table_name = 'import_schemas'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :import_client, class_name: 'ImportClient', foreign_key: 'clientId'
  has_many :import_jobs, class_name: 'ImportJob', foreign_key: 'schemaId', dependent: :nullify

  # Store detectedHeaders and mappings as JSON/Text serialized
  serialize :detectedHeaders, coder: JSON
  serialize :mappings, coder: JSON

  private
  
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
