class CreatePermissionChangeLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :permission_change_logs, id: :string do |t|
      t.string :changedBy, null: false, limit: 191
      t.string :targetType, null: false, limit: 191
      t.string :targetId, null: false, limit: 191
      t.string :permissionKey, null: false, limit: 191
      t.string :action, null: false, limit: 191
      t.text :details
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :permission_change_logs, [:targetType, :targetId], name: 'permission_change_logs_targetType_targetId_idx'
  end
end
