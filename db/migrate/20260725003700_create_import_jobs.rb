class CreateImportJobs < ActiveRecord::Migration[8.0]
  def change
    create_table :import_jobs, id: :string do |t|
      t.string :clientId, null: false, limit: 191
      t.string :schemaId, limit: 191
      t.string :fileName, null: false, limit: 191
      t.string :originalName, null: false, limit: 191
      t.integer :fileSize
      t.string :sheetName, limit: 191
      t.string :status, null: false, default: 'PENDING'
      t.integer :totalRows, null: false, default: 0
      t.integer :processedRows, null: false, default: 0
      t.integer :validRows, null: false, default: 0
      t.integer :errorRows, null: false, default: 0
      t.integer :skippedRows, null: false, default: 0
      t.text :errors
      t.text :detectedHeaders
      t.datetime :startedAt
      t.datetime :completedAt
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.string :createdBy, null: false, limit: 191
    end
    add_index :import_jobs, :clientId, name: 'import_jobs_clientId_idx'
    add_index :import_jobs, :status, name: 'import_jobs_status_idx'
    add_index :import_jobs, :schemaId, name: 'import_jobs_schemaId_fkey'
  end
end
