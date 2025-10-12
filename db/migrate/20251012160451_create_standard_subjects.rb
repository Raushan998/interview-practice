class CreateStandardSubjects < ActiveRecord::Migration[7.2]
  def change
    create_table :standard_subjects do |t|
      t.references :subject
      t.references :standard
      t.timestamps
    end
  end
end
