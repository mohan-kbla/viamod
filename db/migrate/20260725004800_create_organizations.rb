class CreateOrganizations < ActiveRecord::Migration[8.0]
  def change
    create_table :organizations, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :industry, limit: 191
      t.string :website, limit: 191
      t.string :logo, limit: 191
      t.text :address
      t.string :city, limit: 191
      t.string :state, limit: 191
      t.string :country, null: false, default: 'India', limit: 191
      t.string :timezone, null: false, default: 'Asia/Kolkata', limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
