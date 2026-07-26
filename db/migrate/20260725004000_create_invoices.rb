class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices, id: :string do |t|
      t.string :invoiceNo, null: false, limit: 191
      t.string :clientName, null: false, limit: 191
      t.string :clientEmail, limit: 191
      t.decimal :amount, precision: 14, scale: 2, null: false
      t.decimal :tax, precision: 14, scale: 2
      t.decimal :totalAmount, precision: 14, scale: 2, null: false
      t.datetime :dueDate, null: false
      t.datetime :paidDate
      t.string :status, null: false, default: 'DRAFT'
      t.text :items
      t.text :notes
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :invoices, :invoiceNo, unique: true, name: 'invoices_invoiceNo_key'
  end
end
