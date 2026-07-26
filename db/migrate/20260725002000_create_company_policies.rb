class CreateCompanyPolicies < ActiveRecord::Migration[8.0]
  def change
    create_table :company_policies, id: :string do |t|
      t.string :title, null: false, limit: 191
      t.text :description
      t.text :content
      t.boolean :isActive, null: false, default: 1
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
