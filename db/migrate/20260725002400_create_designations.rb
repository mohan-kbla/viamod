class CreateDesignations < ActiveRecord::Migration[8.0]
  def change
    create_table :designations, id: :string do |t|
      t.string :title, null: false, limit: 191
      t.text :description
      t.boolean :isActive, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :designations, :title, unique: true, name: 'designations_title_key'
  end
end
