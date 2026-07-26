class Chat < ApplicationRecord
  self.table_name = 'chats'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :department, class_name: 'Department', foreign_key: 'departmentId', optional: true
  belongs_to :project, class_name: 'Project', foreign_key: 'projectId', optional: true

  has_many :chat_members, class_name: 'ChatMember', foreign_key: 'chatId', dependent: :destroy
  has_many :chat_messages, class_name: 'ChatMessage', foreign_key: 'chatId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
