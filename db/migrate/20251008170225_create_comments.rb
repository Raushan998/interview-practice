class CreateComments < ActiveRecord::Migration[7.2]
  def change
    create_table :comments do |t|
      t.references :task
      t.references :user
      t.references :description
      t.timestamps
    end
  end
end
