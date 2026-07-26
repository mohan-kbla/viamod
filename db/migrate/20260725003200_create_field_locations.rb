class CreateFieldLocations < ActiveRecord::Migration[8.0]
  def change
    create_table :field_locations, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.float :latitude, null: false
      t.float :longitude, null: false
      t.float :accuracy
      t.float :speed
      t.float :heading
      t.float :altitude
      t.text :address
      t.float :batteryLevel
      t.boolean :isMoving, null: false, default: 0
      t.boolean :isMockGps, null: false, default: 0
      t.text :deviceInfo
      t.datetime :recordedAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :field_locations, [:employeeId, :recordedAt], name: 'field_locations_employeeId_recordedAt_idx'
  end
end
