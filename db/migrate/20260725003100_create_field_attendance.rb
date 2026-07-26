class CreateFieldAttendance < ActiveRecord::Migration[8.0]
  def change
    create_table :field_attendance, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.date :date, null: false
      t.datetime :checkInTime
      t.datetime :checkOutTime
      t.float :checkInLat
      t.float :checkInLng
      t.float :checkOutLat
      t.float :checkOutLng
      t.string :checkInAddress, limit: 191
      t.string :checkOutAddress, limit: 191
      t.float :totalHours
      t.float :totalDistance
      t.boolean :isFraudDetected, null: false, default: 0
      t.string :fraudReason, limit: 191
      t.string :selfieUrl, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :field_attendance, [:employeeId, :date], unique: true, name: 'field_attendance_employeeId_date_key'
  end
end
