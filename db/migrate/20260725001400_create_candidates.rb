class CreateCandidates < ActiveRecord::Migration[8.0]
  def change
    create_table :candidates, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :email, null: false, limit: 191
      t.string :phone, limit: 191
      t.string :resumeUrl, limit: 191
      t.string :jobPostingId, null: false, limit: 191
      t.string :stage, null: false, default: 'APPLIED'
      t.integer :rating
      t.text :notes
      t.decimal :aiScore, precision: 3, scale: 1
      t.datetime :interviewDate
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :candidates, :jobPostingId, name: 'candidates_jobPostingId_fkey'
  end
end
