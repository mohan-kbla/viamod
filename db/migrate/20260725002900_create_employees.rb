class CreateEmployees < ActiveRecord::Migration[8.0]
  def change
    create_table :employees, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :userId, null: false, limit: 191
      t.string :departmentId, null: false, limit: 191
      t.string :branchId, limit: 191
      t.string :designation, null: false, limit: 191
      t.string :employmentType, null: false, default: 'FULL_TIME'
      t.datetime :dateOfBirth
      t.string :gender
      t.datetime :dateOfJoining, null: false
      t.datetime :dateOfExit
      t.string :reportingTo, limit: 191
      t.string :managerId, limit: 191
      t.decimal :salary, precision: 12, scale: 2
      t.string :bankAccount, limit: 191
      t.string :bankIfsc, limit: 191
      t.string :bankName, limit: 191
      t.string :panNumber, limit: 191
      t.string :aadharNumber, limit: 191
      t.string :pfNumber, limit: 191
      t.string :esiNumber, limit: 191
      t.text :address
      t.string :emergencyContact, limit: 191
      t.string :middleName, limit: 191
      t.string :fatherName, limit: 191
      t.string :motherName, limit: 191
      t.string :spouseName, limit: 191
      t.string :maritalStatus, limit: 191
      t.string :bloodGroup, limit: 191
      t.string :nationality, default: 'Indian', limit: 191
      t.string :religion, limit: 191
      t.string :personalEmail, limit: 191
      t.text :permanentAddress
      t.string :pinCode, limit: 191
      t.string :state, limit: 191
      t.string :city, limit: 191
      t.string :emergencyContactName, limit: 191
      t.string :emergencyContactNumber, limit: 191
      t.datetime :probationEndDate
      t.datetime :confirmationDate
      t.integer :noticePeriod
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.text :employeeReview
      t.datetime :noticePeriodEndDate
      t.text :separationReason
      t.string :separationType
      t.string :verificationStatus, null: false, default: 'PENDING'
      t.boolean :isArchived, null: false, default: 0
      t.string :workLocationId, limit: 191
      t.string :draNumber, limit: 191
      t.datetime :pvcExpiryDate
      t.string :pvcNumber, limit: 191
      t.text :customFields
      t.string :district, limit: 191
    end
    add_index :employees, :employeeId, unique: true, name: 'employees_employeeId_key'
    add_index :employees, :userId, unique: true, name: 'employees_userId_key'
    add_index :employees, :departmentId, name: 'employees_departmentId_fkey'
    add_index :employees, :branchId, name: 'employees_branchId_fkey'
    add_index :employees, :managerId, name: 'employees_managerId_fkey'
    add_index :employees, :workLocationId, name: 'employees_workLocationId_fkey'
  end
end
