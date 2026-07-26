class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users, id: :string do |t|
      t.string :email, null: false, limit: 191
      t.string :password, null: false, limit: 191
      t.string :firstName, null: false, limit: 191
      t.string :lastName, null: false, limit: 191
      t.string :phone, limit: 191
      t.string :avatar, limit: 191
      t.string :role, null: false, default: 'EMPLOYEE'
      t.string :customRoleId, limit: 191
      t.string :status, null: false, default: 'ACTIVE'
      t.datetime :lastLoginAt
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.datetime :resetPasswordExpires
      t.string :resetPasswordToken, limit: 191
      t.datetime :lastSeen
      t.string :presenceStatus, null: false, default: 'OFFLINE', limit: 191
    end
    add_index :users, :email, unique: true, name: 'users_email_key'
    add_index :users, :customRoleId, name: 'users_customRoleId_fkey'
  end
end
