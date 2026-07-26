class CreateImportClients < ActiveRecord::Migration[8.0]
  def change
    create_table :import_clients, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :code, null: false, limit: 191
      t.text :description
      t.text :metadata
      t.boolean :isActive, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :import_clients, :code, unique: true, name: 'import_clients_code_key'
  end
end
