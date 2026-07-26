class CreateCallLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :call_logs, id: :string do |t|
      t.string :agentId, null: false, limit: 191
      t.string :campaignId, null: false, limit: 191
      t.string :callType, null: false, limit: 191
      t.integer :duration, null: false
      t.integer :waitTime
      t.string :disposition, limit: 191
      t.string :recording, limit: 191
      t.text :notes
      t.integer :csatRating
      t.datetime :calledAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :call_logs, :agentId, name: 'call_logs_agentId_fkey'
    add_index :call_logs, :campaignId, name: 'call_logs_campaignId_fkey'
  end
end
