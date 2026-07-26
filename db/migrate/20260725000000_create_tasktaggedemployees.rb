class CreateTasktaggedemployees < ActiveRecord::Migration[8.0]
  def change
    create_table :_tasktaggedemployees, id: false do |t|
      t.string :A, null: false, limit: 191
      t.string :B, null: false, limit: 191
    end
    add_index :_tasktaggedemployees, [:A, :B], unique: true, name: '_TaskTaggedEmployees_AB_unique'
    add_index :_tasktaggedemployees, :B, name: '_TaskTaggedEmployees_B_index'
  end
end
