class CreateAuditLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :audit_logs, id: :string do |t|
      t.string :userId, null: false, limit: 191
      t.string :action, null: false, limit: 191
      t.string :entity, null: false, limit: 191
      t.string :entityId, limit: 191
      t.text :details
      t.string :ipAddress, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :audit_logs, :userId, name: 'audit_logs_userId_fkey'
  end
end
