class CreatePayroll < ActiveRecord::Migration[8.0]
  def change
    create_table :payroll, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.integer :month, null: false
      t.integer :year, null: false
      t.decimal :basicSalary, precision: 12, scale: 2, null: false
      t.decimal :hra, precision: 12, scale: 2
      t.decimal :da, precision: 12, scale: 2
      t.decimal :allowances, precision: 12, scale: 2
      t.decimal :overtime, precision: 12, scale: 2
      t.decimal :grossSalary, precision: 12, scale: 2, null: false
      t.decimal :pf, precision: 12, scale: 2
      t.decimal :esi, precision: 12, scale: 2
      t.decimal :tds, precision: 12, scale: 2
      t.decimal :professionalTax, precision: 12, scale: 2
      t.decimal :otherDeductions, precision: 12, scale: 2
      t.decimal :totalDeductions, precision: 12, scale: 2, null: false
      t.decimal :netSalary, precision: 12, scale: 2, null: false
      t.string :status, null: false, default: 'DRAFT'
      t.datetime :paidAt
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :payroll, [:employeeId, :month, :year], unique: true, name: 'payroll_employeeId_month_year_key'
  end
end
