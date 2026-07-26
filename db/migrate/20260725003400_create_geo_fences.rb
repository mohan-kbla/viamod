class CreateGeoFences < ActiveRecord::Migration[8.0]
  def change
    create_table :geo_fences, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :description, limit: 191
      t.string :type, null: false, default: 'CIRCLE'
      t.float :latitude
      t.float :longitude
      t.float :radius
      t.text :coordinates
      t.string :clientName, limit: 191
      t.boolean :isActive, null: false, default: 1
      t.string :color, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
