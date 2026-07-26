class MessageReaction < ApplicationRecord
  self.table_name = 'message_reactions'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :message, class_name: 'ChatMessage', foreign_key: 'messageId'
  belongs_to :user, class_name: 'User', foreign_key: 'userId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
