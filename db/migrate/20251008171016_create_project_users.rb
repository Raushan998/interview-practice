class CreateProjectUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :project_users do |t|
      t.references :user
      t.references :project
      t.integer :project_role
      t.timestamps
    end
  end
end
