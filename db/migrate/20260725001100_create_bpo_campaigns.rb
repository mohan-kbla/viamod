class CreateBpoCampaigns < ActiveRecord::Migration[8.0]
  def change
    create_table :bpo_campaigns, id: :string do |t|
      t.string :name, null: false, limit: 191
      t.string :client, null: false, limit: 191
      t.string :type, null: false, default: 'Voice', limit: 191
      t.datetime :startDate, null: false
      t.datetime :endDate
      t.decimal :slaTarget, precision: 5, scale: 2, null: false
      t.string :responseTarget, limit: 191
      t.boolean :isActive, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
