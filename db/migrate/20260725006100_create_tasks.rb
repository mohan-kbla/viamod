class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks, id: :string do |t|
      t.string :taskId, null: false, limit: 191
      t.string :title, null: false, limit: 191
      t.text :description
      t.string :type, null: false, default: 'TASK'
      t.string :priority, null: false, default: 'MEDIUM'
      t.string :status, null: false, default: 'To Do', limit: 191
      t.string :assigneeId, limit: 191
      t.string :reporterId, limit: 191
      t.string :departmentId, limit: 191
      t.string :projectId, limit: 191
      t.datetime :dueDate
      t.decimal :estimatedHours, precision: 5, scale: 2
      t.text :labels
      t.text :attachments
      t.datetime :createdAt, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.datetime :updatedAt, null: false
    end
    add_index :tasks, :taskId, unique: true, name: 'tasks_taskId_key'
    add_index :tasks, :assigneeId, name: 'tasks_assigneeId_idx'
    add_index :tasks, :reporterId, name: 'tasks_reporterId_idx'
    add_index :tasks, :departmentId, name: 'tasks_departmentId_idx'
    add_index :tasks, :projectId, name: 'tasks_projectId_idx'
  end
end
