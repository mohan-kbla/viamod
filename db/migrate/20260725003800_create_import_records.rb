class CreateImportRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :import_records, id: :string do |t|
      t.string :clientId, null: false, limit: 191
      t.string :jobId, null: false, limit: 191
      t.integer :rowIndex, null: false
      t.text :data, null: false
      t.text :rawData, null: false
      t.string :status, null: false, default: 'VALID'
      t.text :errors
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :import_records, :clientId, name: 'import_records_clientId_idx'
    add_index :import_records, :jobId, name: 'import_records_jobId_idx'
    add_index :import_records, [:clientId, :status], name: 'import_records_clientId_status_idx'
  end
end
