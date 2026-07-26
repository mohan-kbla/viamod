class CreateDepartments < ActiveRecord::Migration[8.0]
  def change
    create_table :departments, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :code, null: false, limit: 191
      t.text :description
      t.string :organizationId, null: false, limit: 191
      t.string :headId, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :departments, :code, unique: true, name: 'departments_code_key'
    add_index :departments, :organizationId, name: 'departments_organizationId_fkey'
  end
end
