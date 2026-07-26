class CreateAttendanceLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :attendance_logs, id: :string do |t|
      t.string :attendanceId, null: false, limit: 191
      t.datetime :checkIn, null: false
      t.datetime :checkOut
      t.string :source, limit: 191
      t.decimal :latitude, precision: 10, scale: 8
      t.decimal :longitude, precision: 11, scale: 8
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :attendance_logs, :attendanceId, name: 'attendance_logs_attendanceId_fkey'
  end
end
