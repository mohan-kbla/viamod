class CreateCustomRoles < ActiveRecord::Migration[8.0]
  def change
    create_table :custom_roles, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.text :description
      t.integer :level, null: false, default: 5
      t.text :permissions, null: false
      t.boolean :isSystem, null: false, default: 0
      t.string :color, limit: 191
      t.string :parentRoleId, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :custom_roles, :name, unique: true, name: 'custom_roles_name_key'
    add_index :custom_roles, :parentRoleId, name: 'custom_roles_parentRoleId_fkey'
  end
end
