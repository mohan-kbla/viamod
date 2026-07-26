class CreatePermissions < ActiveRecord::Migration[8.0]
  def change
    create_table :permissions, id: :string do |t|
      t.string :module, null: false, limit: 191
      t.string :action, null: false, limit: 191
      t.string :scope, null: false, default: 'self', limit: 191
      t.string :description, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :permissions, [:module, :action, :scope], unique: true, name: 'permissions_module_action_scope_key'
  end
end
