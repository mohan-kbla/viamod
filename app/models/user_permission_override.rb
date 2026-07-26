class UserPermissionOverride < ApplicationRecord
  self.table_name = 'user_permission_overrides'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :permission, class_name: 'Permission', foreign_key: 'permissionId'
  belongs_to :user, class_name: 'User', foreign_key: 'userId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
