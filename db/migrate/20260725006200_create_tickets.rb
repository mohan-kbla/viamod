class CreateTickets < ActiveRecord::Migration[8.0]
  def change
    create_table :tickets, id: :string do |t|
      t.string :ticketId, null: false, limit: 191
      t.string :subject, null: false, limit: 191
      t.text :description
      t.string :category, null: false, limit: 191
      t.string :priority, null: false, default: 'MEDIUM'
      t.string :status, null: false, default: 'OPEN'
      t.string :campaignId, limit: 191
      t.string :assigneeId, limit: 191
      t.datetime :resolvedAt
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :tickets, :ticketId, unique: true, name: 'tickets_ticketId_key'
    add_index :tickets, :campaignId, name: 'tickets_campaignId_fkey'
  end
end
