class CreateBpoAgents < ActiveRecord::Migration[8.0]
  def change
    create_table :bpo_agents, id: :string do |t|
      t.string :employeeId, null: false, limit: 191
      t.string :campaignId, null: false, limit: 191
      t.string :status, null: false, default: 'OFFLINE'
      t.integer :totalCalls, null: false, default: 0
      t.string :avgHandleTime, limit: 191
      t.decimal :csatScore, precision: 2, scale: 1
      t.integer :qualityScore
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :bpo_agents, :campaignId, name: 'bpo_agents_campaignId_fkey'
  end
end
