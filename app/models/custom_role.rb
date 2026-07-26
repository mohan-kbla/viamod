class CustomRole < ApplicationRecord
  self.table_name = 'custom_roles'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :parent_role, class_name: 'CustomRole', foreign_key: 'parentRoleId', optional: true

  has_many :role_permissions, class_name: 'RolePermission', foreign_key: 'roleId', dependent: :destroy
  has_many :users, class_name: 'User', foreign_key: 'customRoleId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
