class CreateLeaveBalances < ActiveRecord::Migration[8.0]
  def change
    create_table :leave_balances, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :leaveType, null: false
      t.integer :quarter, null: false
      t.integer :year, null: false
      t.integer :credited, null: false
      t.integer :used, null: false, default: 0
      t.integer :carried, null: false, default: 0
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :leave_balances, [:employeeId, :leaveType, :quarter, :year], unique: true, name: 'leave_balances_employeeId_leaveType_quarter_year_key'
  end
end
