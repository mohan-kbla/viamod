class Client < ApplicationRecord
  self.table_name = 'clients'
  self.primary_key = 'id'

  before_create :generate_uuid


  has_many :client_contacts, class_name: 'ClientContact', foreign_key: 'clientId', dependent: :destroy

  def self.ransackable_attributes(auth_object = nil)
    ["code", "name", "manager", "status", "industry"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["client_contacts"]
  end

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
