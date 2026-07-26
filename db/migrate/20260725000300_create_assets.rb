class CreateAssets < ActiveRecord::Migration[8.0]
  def change
    create_table :assets, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :category, null: false, limit: 191
      t.string :serialNumber, limit: 191
      t.datetime :purchaseDate
      t.decimal :purchasePrice, precision: 12, scale: 2
      t.string :condition, null: false, default: 'Good', limit: 191
      t.boolean :isAvailable, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :assets, :serialNumber, unique: true, name: 'assets_serialNumber_key'
  end
end
