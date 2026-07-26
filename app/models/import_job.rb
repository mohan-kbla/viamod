class ImportJob < ApplicationRecord
  self.table_name = 'import_jobs'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :import_client, class_name: 'ImportClient', foreign_key: 'clientId'
  belongs_to :import_schema, class_name: 'ImportSchema', foreign_key: 'schemaId', optional: true
  has_many :import_records, class_name: 'ImportRecord', foreign_key: 'jobId', dependent: :destroy

  serialize :detectedHeaders, coder: JSON
  serialize :errors, coder: JSON

  def self.instance_method_already_implemented?(method_name)
    return true if method_name == 'errors'
    super
  end

  def job_errors
    self[:errors]
  end

  def job_errors=(val)
    self[:errors] = val
  end

  private
  
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
