class CreateJobApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :job_applications, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :fathersName, null: false, limit: 191
      t.datetime :dob, null: false
      t.string :contactNo, null: false, limit: 191
      t.string :email, null: false, limit: 191
      t.text :address, null: false
      t.string :highestQualification, null: false, limit: 191
      t.string :certification, limit: 191
      t.string :appliedFor, null: false, limit: 191
      t.decimal :currentCtc, precision: 12, scale: 2
      t.decimal :expectedCtc, precision: 12, scale: 2
      t.decimal :yearsOfExperience, precision: 4, scale: 1
      t.string :cvFilePath, limit: 191
      t.string :status, null: false, default: 'NEW'
      t.text :notes
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.string :aadharCard, limit: 191
      t.string :alternateMobile, limit: 191
      t.string :assignedToId, limit: 191
      t.string :educationBoard, limit: 191
      t.datetime :expectedJoiningDate
      t.text :experienceDetails
      t.string :experienceType, limit: 191
      t.boolean :hasReference, null: false, default: 0
      t.string :maritalStatus, limit: 191
      t.string :marksObtained, limit: 191
      t.string :panCard, limit: 191
      t.string :referenceContact, limit: 191
      t.string :referenceEmail, limit: 191
      t.string :referenceName, limit: 191
    end
    add_index :job_applications, :assignedToId, name: 'job_applications_assignedToId_fkey'
  end
end
