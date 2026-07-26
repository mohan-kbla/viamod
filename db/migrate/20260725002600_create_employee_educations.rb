class CreateEmployeeEducations < ActiveRecord::Migration[8.0]
  def change
    create_table :employee_educations, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :degree, null: false, limit: 191
      t.string :institution, null: false, limit: 191
      t.string :passingYear, null: false, limit: 191
      t.string :marks, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :employee_educations, :employeeId, name: 'employee_educations_employeeId_idx'
  end
end
