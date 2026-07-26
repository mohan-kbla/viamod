class CreateAssetAssignments < ActiveRecord::Migration[8.0]
  def change
    create_table :asset_assignments, id: :string do |t|
      t.string :assetId, null: false, limit: 191
      t.string :employeeId, null: false, limit: 191
      t.datetime :assignedAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :returnedAt
      t.string :notes, limit: 191
    end
    add_index :asset_assignments, :assetId, name: 'asset_assignments_assetId_fkey'
    add_index :asset_assignments, :employeeId, name: 'asset_assignments_employeeId_fkey'
  end
end
