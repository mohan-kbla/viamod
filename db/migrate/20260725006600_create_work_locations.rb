class CreateWorkLocations < ActiveRecord::Migration[8.0]
  def change
    create_table :work_locations, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :code, limit: 191
      t.text :address
      t.string :city, limit: 191
      t.string :state, limit: 191
      t.string :organizationId, null: false, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :work_locations, :code, unique: true, name: 'work_locations_code_key'
    add_index :work_locations, :organizationId, name: 'work_locations_organizationId_fkey'
  end
end
