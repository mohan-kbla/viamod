class CreateAttendance < ActiveRecord::Migration[8.0]
  def change
    create_table :attendance, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.date :date, null: false
      t.datetime :checkIn
      t.datetime :checkOut
      t.string :status, null: false, default: 'PRESENT'
      t.decimal :workHours, precision: 4, scale: 2
      t.decimal :overtime, precision: 4, scale: 2
      t.string :notes, limit: 191
      t.string :source, limit: 191
      t.decimal :latitude, precision: 10, scale: 8
      t.decimal :longitude, precision: 11, scale: 8
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :attendance, [:employeeId, :date], unique: true, name: 'attendance_employeeId_date_key'
  end
end
