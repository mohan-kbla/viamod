class CreateEmployeeExperiences < ActiveRecord::Migration[8.0]
  def change
    create_table :employee_experiences, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :companyName, null: false, limit: 191
      t.string :designation, null: false, limit: 191
      t.datetime :startDate
      t.datetime :endDate
      t.text :description
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.string :superiorContact, limit: 191
      t.string :superiorName, limit: 191
    end
    add_index :employee_experiences, :employeeId, name: 'employee_experiences_employeeId_idx'
  end
end
