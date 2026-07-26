class CreateCourses < ActiveRecord::Migration[8.0]
  def change
    create_table :courses, id: :string do |t|
      t.string :title, null: false, limit: 191
      t.text :description
      t.string :category, null: false, limit: 191
      t.string :duration, null: false, limit: 191
      t.string :level, null: false, default: 'Beginner', limit: 191
      t.text :content
      t.boolean :isActive, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
