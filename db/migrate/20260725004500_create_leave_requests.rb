class CreateLeaveRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :leave_requests, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :leaveType, null: false
      t.date :fromDate, null: false
      t.date :toDate, null: false
      t.integer :totalDays, null: false
      t.text :reason
      t.string :status, null: false, default: 'PENDING'
      t.string :approvedBy, limit: 191
      t.datetime :approvedAt
      t.string :rejectedReason, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.string :attachmentUrl, limit: 191
    end
    add_index :leave_requests, :employeeId, name: 'leave_requests_employeeId_fkey'
  end
end
