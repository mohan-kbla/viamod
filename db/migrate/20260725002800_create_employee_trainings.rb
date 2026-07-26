class CreateEmployeeTrainings < ActiveRecord::Migration[8.0]
  def change
    create_table :employee_trainings, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :courseId, null: false, limit: 191
      t.integer :progress, null: false, default: 0
      t.integer :score
      t.datetime :startedAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :completedAt
      t.string :certificate, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :employee_trainings, [:employeeId, :courseId], unique: true, name: 'employee_trainings_employeeId_courseId_key'
    add_index :employee_trainings, :courseId, name: 'employee_trainings_courseId_fkey'
  end
end
