class CreatePerformanceReviews < ActiveRecord::Migration[8.0]
  def change
    create_table :performance_reviews, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :reviewerId, null: false, limit: 191
      t.string :period, null: false, limit: 191
      t.decimal :rating, precision: 2, scale: 1
      t.text :goals
      t.text :strengths
      t.text :improvements
      t.text :comments
      t.string :status, null: false, default: 'PENDING', limit: 191
      t.datetime :completedAt
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :performance_reviews, :employeeId, name: 'performance_reviews_employeeId_fkey'
  end
end
