class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks do |t|
      t.references :project
      t.text :title
      t.text :description
      t.integer :status
      t.timestamps
    end
  end
end
