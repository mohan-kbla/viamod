class CreateLeavePolicies < ActiveRecord::Migration[8.0]
  def change
    create_table :leave_policies, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :leaveType, null: false
      t.integer :totalDays, null: false
      t.boolean :carryForward, null: false, default: 0
      t.integer :maxCarry
      t.string :description, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.string :allocationMode, null: false, default: 'ANNUAL', limit: 191
      t.integer :quarterlyDays, null: false, default: 0
    end
  end
end
