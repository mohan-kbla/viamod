class Permission < ApplicationRecord
  self.table_name = 'permissions'
  self.primary_key = 'id'

  before_create :generate_uuid


  has_many :role_permissions, class_name: 'RolePermission', foreign_key: 'permissionId', dependent: :destroy
  has_many :user_permission_overrides, class_name: 'UserPermissionOverride', foreign_key: 'permissionId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
