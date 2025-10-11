class CreateProjects < ActiveRecord::Migration[7.2]
  def change
    create_table :projects do |t|
      t.string :name
      t.references :organisation
      t.text :description
      t.references :user
      t.timestamps
    end
  end
end
