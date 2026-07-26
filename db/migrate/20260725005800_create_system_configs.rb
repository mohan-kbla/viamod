class CreateSystemConfigs < ActiveRecord::Migration[8.0]
  def change
    create_table :system_configs, id: :string do |t|
      t.string :key, null: false, limit: 191
      t.text :value, null: false
      t.datetime :updatedAt, null: false
    end
    add_index :system_configs, :key, unique: true, name: 'system_configs_key_key'
  end
end
