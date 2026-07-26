class CreateChatMembers < ActiveRecord::Migration[8.0]
  def change
    create_table :chat_members, id: :string do |t|
      t.string :chatId, null: false, limit: 191
      t.string :userId, null: false, limit: 191
      t.string :role, null: false, default: 'MEMBER'
      t.datetime :joinedAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.string :lastReadMessageId, limit: 191
    end
    add_index :chat_members, [:chatId, :userId], unique: true, name: 'chat_members_chatId_userId_key'
    add_index :chat_members, :userId, name: 'chat_members_userId_fkey'
  end
end
