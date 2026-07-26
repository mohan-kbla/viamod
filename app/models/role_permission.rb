class RolePermission < ApplicationRecord
  self.table_name = 'role_permissions'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :permission, class_name: 'Permission', foreign_key: 'permissionId'
  belongs_to :role, class_name: 'CustomRole', foreign_key: 'roleId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
