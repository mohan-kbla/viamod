class CreateRolePermissions < ActiveRecord::Migration[8.0]
  def change
    create_table :role_permissions, id: :string do |t|
      t.string :roleId, null: false, limit: 191
      t.string :permissionId, null: false, limit: 191
      t.boolean :granted, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :role_permissions, [:roleId, :permissionId], unique: true, name: 'role_permissions_roleId_permissionId_key'
    add_index :role_permissions, :permissionId, name: 'role_permissions_permissionId_fkey'
  end
end
