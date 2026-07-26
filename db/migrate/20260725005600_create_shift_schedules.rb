class CreateShiftSchedules < ActiveRecord::Migration[8.0]
  def change
    create_table :shift_schedules, id: :string do |t|
      t.string :shiftId, null: false, limit: 191
      t.string :employeeId, null: false, limit: 191
      t.date :date, null: false
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :shift_schedules, [:employeeId, :date], unique: true, name: 'shift_schedules_employeeId_date_key'
    add_index :shift_schedules, :shiftId, name: 'shift_schedules_shiftId_fkey'
  end
end
