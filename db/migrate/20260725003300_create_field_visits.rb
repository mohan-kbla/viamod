class CreateFieldVisits < ActiveRecord::Migration[8.0]
  def change
    create_table :field_visits, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :clientName, null: false, limit: 191
      t.string :clientAddress, limit: 191
      t.float :latitude
      t.float :longitude
      t.string :status, null: false, default: 'PLANNED'
      t.datetime :checkInTime
      t.datetime :checkOutTime
      t.integer :duration
      t.text :notes
      t.text :photoUrls
      t.string :geoFenceId, limit: 191
      t.datetime :scheduledAt
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.string :completedAddress, limit: 191
      t.float :completedLatitude
      t.float :completedLongitude
      t.text :documentUrls
      t.text :meetingResponse
      t.string :reachedAddress, limit: 191
      t.float :reachedLatitude
      t.float :reachedLongitude
    end
    add_index :field_visits, :employeeId, name: 'field_visits_employeeId_fkey'
  end
end
