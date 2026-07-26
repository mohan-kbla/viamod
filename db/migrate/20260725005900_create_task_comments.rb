class CreateTaskComments < ActiveRecord::Migration[8.0]
  def change
    create_table :task_comments, id: :string do |t|
      t.string :taskId, null: false, limit: 191
      t.string :userId, null: false, limit: 191
      t.text :content, null: false
      t.text :mentions
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
      t.text :attachments
    end
    add_index :task_comments, :taskId, name: 'task_comments_taskId_idx'
    add_index :task_comments, :userId, name: 'task_comments_userId_idx'
  end
end
