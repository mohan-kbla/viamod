class CreateVendors < ActiveRecord::Migration[8.0]
  def change
    create_table :vendors, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :category, null: false, limit: 191
      t.string :contactName, limit: 191
      t.string :email, limit: 191
      t.string :phone, limit: 191
      t.text :address
      t.string :city, limit: 191
      t.decimal :rating, precision: 2, scale: 1
      t.decimal :totalSpent, precision: 14, scale: 2
      t.boolean :isActive, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
