class CreateEmployeeDocuments < ActiveRecord::Migration[8.0]
  def change
    create_table :employee_documents, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :name, null: false, limit: 191
      t.string :fileUrl, null: false, limit: 191
      t.string :fileType, null: false, limit: 191
      t.integer :fileSize, null: false
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :employee_documents, :employeeId, name: 'employee_documents_employeeId_fkey'
  end
end
