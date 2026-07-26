class CreateJobPostings < ActiveRecord::Migration[8.0]
  def change
    create_table :job_postings, id: :string do |t|
      t.string :title, null: false, limit: 191
      t.text :description
      t.string :department, null: false, limit: 191
      t.string :location, null: false, limit: 191
      t.string :salaryRange, limit: 191
      t.string :type, null: false, default: 'Full-Time', limit: 191
      t.boolean :isActive, null: false, default: 1
      t.datetime :closingDate
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
