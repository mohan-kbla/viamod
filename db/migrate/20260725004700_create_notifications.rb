class CreateNotifications < ActiveRecord::Migration[8.0]
  def change
    create_table :notifications, id: :string do |t|
      t.string :userId, null: false, limit: 191
      t.string :title, null: false, limit: 191
      t.text :message, null: false
      t.string :type, null: false, limit: 191
      t.boolean :isRead, null: false, default: 0
      t.string :link, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :notifications, :userId, name: 'notifications_userId_fkey'
  end
end
