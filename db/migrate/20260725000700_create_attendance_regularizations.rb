class CreateAttendanceRegularizations < ActiveRecord::Migration[8.0]
  def change
    create_table :attendance_regularizations, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.date :date, null: false
      t.datetime :checkIn
      t.datetime :checkOut
      t.text :reason
      t.string :status, null: false, default: 'PENDING'
      t.string :approvedBy, limit: 191
      t.datetime :approvedAt
      t.text :rejectedReason
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :attendance_regularizations, :employeeId, name: 'attendance_regularizations_employeeId_idx'
  end
end
