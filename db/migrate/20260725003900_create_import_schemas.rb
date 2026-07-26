class CreateImportSchemas < ActiveRecord::Migration[8.0]
  def change
    create_table :import_schemas, id: :string do |t|
      t.string :clientId, null: false, limit: 191
      t.string :name, null: false, limit: 191
      t.string :description, limit: 191
      t.text :detectedHeaders, null: false
      t.text :mappings, null: false
      t.boolean :isActive, null: false, default: 1
      t.integer :version, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :import_schemas, :clientId, name: 'import_schemas_clientId_fkey'
  end
end
