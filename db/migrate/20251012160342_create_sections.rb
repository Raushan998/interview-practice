class CreateSections < ActiveRecord::Migration[7.2]
  def change
    create_table :sections do |t|
      t.string :name
      t.references :standard
      t.timestamps
    end
  end
end
