class CreateClientContacts < ActiveRecord::Migration[8.0]
  def change
    create_table :client_contacts, id: :string do |t|
      t.string :clientId, null: false, limit: 191
      t.string :name, null: false, limit: 191
      t.string :designation, limit: 191
      t.string :email, null: false, limit: 191
      t.string :phone, limit: 191
      t.boolean :isPrimary, null: false, default: 0
    end
    add_index :client_contacts, :clientId, name: 'client_contacts_clientId_fkey'
  end
end
