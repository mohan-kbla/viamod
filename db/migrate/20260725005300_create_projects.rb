class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.text :description
      t.string :departmentId, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :projects, :departmentId, name: 'projects_departmentId_idx'
  end
end
