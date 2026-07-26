class CreateQuarterlyGoals < ActiveRecord::Migration[8.0]
  def change
    create_table :quarterly_goals, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :period, null: false, limit: 191
      t.string :title, null: false, limit: 191
      t.text :description
      t.text :employeeComment
      t.string :achievementStatus, limit: 191
      t.text :managerComment
      t.string :status, null: false, default: 'DRAFT', limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :quarterly_goals, :employeeId, name: 'quarterly_goals_employeeId_fkey'
  end
end
