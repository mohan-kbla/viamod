class ImportRecord < ApplicationRecord
  self.table_name = 'import_records'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :import_client, class_name: 'ImportClient', foreign_key: 'clientId'
  belongs_to :import_job, class_name: 'ImportJob', foreign_key: 'jobId'

  serialize :data, coder: JSON
  serialize :rawData, coder: JSON
  serialize :errors, coder: JSON

  def self.instance_method_already_implemented?(method_name)
    return true if method_name == 'errors'
    super
  end

  def record_errors
    self[:errors]
  end

  def record_errors=(val)
    self[:errors] = val
  end

  private
  
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
