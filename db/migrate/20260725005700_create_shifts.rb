class CreateShifts < ActiveRecord::Migration[8.0]
  def change
    create_table :shifts, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :departmentId, limit: 191
      t.string :startTime, null: false, limit: 191
      t.string :endTime, null: false, limit: 191
      t.integer :breakMinutes, null: false, default: 60
      t.boolean :isActive, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :shifts, :departmentId, name: 'shifts_departmentId_fkey'
  end
end
