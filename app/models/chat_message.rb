class ChatMessage < ApplicationRecord
  self.table_name = 'chat_messages'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :reply_to, class_name: 'ChatMessage', foreign_key: 'replyToId', optional: true
  belongs_to :chat, class_name: 'Chat', foreign_key: 'chatId'
  belongs_to :sender, class_name: 'User', foreign_key: 'senderId', optional: true

  has_many :message_reactions, class_name: 'MessageReaction', foreign_key: 'messageId', dependent: :destroy

  after_create_commit :broadcast_message

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end

  def broadcast_message
    ActionCable.server.broadcast("chat_room_#{self.chatId}", {
      id: self.id,
      content: self.content,
      senderName: self.sender&.full_name || 'System',
      senderId: self.senderId,
      createdAt: self.createdAt.strftime('%b %d, %Y %I:%M %p')
    })
  end
end
