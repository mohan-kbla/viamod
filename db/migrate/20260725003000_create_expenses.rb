class CreateExpenses < ActiveRecord::Migration[8.0]
  def change
    create_table :expenses, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :category, null: false, limit: 191
      t.string :description, null: false, limit: 191
      t.decimal :amount, precision: 12, scale: 2, null: false
      t.string :receipt, limit: 191
      t.string :status, null: false, default: 'PENDING'
      t.string :approvedBy, limit: 191
      t.datetime :approvedAt
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :expenses, :employeeId, name: 'expenses_employeeId_fkey'
  end
end
