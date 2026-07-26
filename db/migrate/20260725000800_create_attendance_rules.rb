class CreateAttendanceRules < ActiveRecord::Migration[8.0]
  def change
    create_table :attendance_rules, id: :string do |t|
      t.decimal :fullDayHours, precision: 4, scale: 2, null: false
      t.decimal :halfDayHours, precision: 4, scale: 2, null: false
      t.integer :gracePeriodMins, null: false, default: 0
      t.date :effectiveDate, null: false
      t.boolean :isActive, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
