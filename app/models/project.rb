class Project < ApplicationRecord
  self.table_name = 'projects'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :department, class_name: 'Department', foreign_key: 'departmentId', optional: true

  has_many :chats, class_name: 'Chat', foreign_key: 'projectId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
