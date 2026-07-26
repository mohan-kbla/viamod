class CreateUserPermissionOverrides < ActiveRecord::Migration[8.0]
  def change
    create_table :user_permission_overrides, id: :string do |t|
      t.string :userId, null: false, limit: 191
      t.string :permissionId, null: false, limit: 191
      t.boolean :granted, null: false
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :user_permission_overrides, [:userId, :permissionId], unique: true, name: 'user_permission_overrides_userId_permissionId_key'
    add_index :user_permission_overrides, :permissionId, name: 'user_permission_overrides_permissionId_fkey'
  end
end
