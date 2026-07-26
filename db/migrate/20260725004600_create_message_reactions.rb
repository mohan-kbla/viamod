class CreateMessageReactions < ActiveRecord::Migration[8.0]
  def change
    create_table :message_reactions, id: :string do |t|
      t.string :messageId, null: false, limit: 191
      t.string :userId, null: false, limit: 191
      t.string :emoji, null: false, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :message_reactions, [:messageId, :userId, :emoji], unique: true, name: 'message_reactions_messageId_userId_emoji_key'
    add_index :message_reactions, :userId, name: 'message_reactions_userId_fkey'
  end
end
