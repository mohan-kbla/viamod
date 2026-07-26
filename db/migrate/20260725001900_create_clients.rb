class CreateClients < ActiveRecord::Migration[8.0]
  def change
    create_table :clients, id: :string do |t|
      t.string :code, null: false, limit: 191
      t.string :name, null: false, limit: 191
      t.string :industry, null: false, limit: 191
      t.string :gst, limit: 191
      t.string :pan, limit: 191
      t.string :website, limit: 191
      t.string :city, null: false, limit: 191
      t.string :state, limit: 191
      t.string :country, null: false, default: 'India', limit: 191
      t.string :manager, null: false, limit: 191
      t.string :status, null: false, default: 'Active', limit: 191
      t.string :branchId, null: false, limit: 191
      t.string :contractTitle, limit: 191
      t.datetime :startDate
      t.datetime :endDate
      t.float :slaTarget
      t.string :billingCycle, limit: 191
      t.string :paymentTerms, limit: 191
      t.string :currency, limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :clients, :code, unique: true, name: 'clients_code_key'
  end
end
