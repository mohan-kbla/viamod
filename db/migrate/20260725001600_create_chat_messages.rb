class CreateChatMessages < ActiveRecord::Migration[8.0]
  def change
    create_table :chat_messages, id: :string do |t|
      t.string :chatId, null: false, limit: 191
      t.string :senderId, limit: 191
      t.text :content, null: false
      t.string :type, null: false, default: 'TEXT'
      t.string :fileUrl, limit: 191
      t.string :fileName, limit: 191
      t.integer :fileSize
      t.string :fileMimeType, limit: 191
      t.string :replyToId, limit: 191
      t.boolean :isEdited, null: false, default: 0
      t.boolean :isDeletedForEveryone, null: false, default: 0
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :chat_messages, :chatId, name: 'chat_messages_chatId_idx'
    add_index :chat_messages, :replyToId, name: 'chat_messages_replyToId_fkey'
    add_index :chat_messages, :senderId, name: 'chat_messages_senderId_fkey'
  end
end
