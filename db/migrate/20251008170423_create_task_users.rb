class CreateTaskUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :task_users do |t|
      t.references :user
      t.references :task
      t.integer :task_role
      t.timestamps
    end
  end
end
