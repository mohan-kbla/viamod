class CreateAiInsights < ActiveRecord::Migration[8.0]
  def change
    create_table :ai_insights, id: :string do |t|
      t.string :title, null: false, limit: 191
      t.string :category, null: false, limit: 191
      t.text :summary, null: false
      t.text :details
      t.decimal :confidence, precision: 5, scale: 2, null: false
      t.string :status, null: false, default: 'NEW', limit: 191
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
  end
end
