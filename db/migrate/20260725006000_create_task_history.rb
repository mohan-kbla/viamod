class CreateTaskHistory < ActiveRecord::Migration[8.0]
  def change
    create_table :task_history, id: :string do |t|
      t.string :taskId, null: false, limit: 191
      t.string :userId, null: false, limit: 191
      t.string :action, null: false
      t.text :oldValue
      t.text :newValue
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    add_index :task_history, :taskId, name: 'task_history_taskId_idx'
    add_index :task_history, :userId, name: 'task_history_userId_idx'
  end
end
