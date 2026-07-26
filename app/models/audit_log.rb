class AuditLog < ApplicationRecord
  self.table_name = 'audit_logs'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :entity, class_name: 'String', foreign_key: 'entityId', optional: true
  belongs_to :user, class_name: 'User', foreign_key: 'userId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
