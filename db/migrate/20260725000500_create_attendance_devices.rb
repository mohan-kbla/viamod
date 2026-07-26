class CreateAttendanceDevices < ActiveRecord::Migration[8.0]
  def change
    create_table :attendance_devices, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :serialNumber, null: false, limit: 191
      t.string :ipAddress, limit: 191
      t.string :status, null: false, default: 'ACTIVE'
      t.string :branchId, null: false, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :attendance_devices, :serialNumber, unique: true, name: 'attendance_devices_serialNumber_key'
    add_index :attendance_devices, :branchId, name: 'attendance_devices_branchId_fkey'
  end
end
