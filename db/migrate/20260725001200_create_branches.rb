class CreateBranches < ActiveRecord::Migration[8.0]
  def change
    create_table :branches, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :code, null: false, limit: 191
      t.text :address
      t.string :city, null: false, limit: 191
      t.string :state, null: false, limit: 191
      t.string :organizationId, null: false, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :branches, :code, unique: true, name: 'branches_code_key'
    add_index :branches, :organizationId, name: 'branches_organizationId_fkey'
  end
end
