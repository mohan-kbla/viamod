class CreateChats < ActiveRecord::Migration[8.0]
  def change
    create_table :chats, id: :string do |t|
      t.string :name, limit: 191
      t.text :description
      t.string :avatar, limit: 191
      t.string :type, null: false
      t.boolean :isArchived, null: false, default: 0
      t.string :departmentId, limit: 191
      t.string :projectId, limit: 191
      t.string :createdBy, null: false, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.boolean :onlyAdminsCanMessage, null: false, default: 0
    end
    add_index :chats, :type, name: 'chats_type_idx'
    add_index :chats, :departmentId, name: 'chats_departmentId_fkey'
    add_index :chats, :projectId, name: 'chats_projectId_fkey'
  end
end
