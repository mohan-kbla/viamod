class ClientContact < ApplicationRecord
  self.table_name = 'client_contacts'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :client, class_name: 'Client', foreign_key: 'clientId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
