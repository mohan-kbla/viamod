class CreateHolidays < ActiveRecord::Migration[8.0]
  def change
    create_table :holidays, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.date :date, null: false
      t.string :type, null: false, limit: 191
      t.boolean :isOptional, null: false, default: 0
      t.string :description, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
