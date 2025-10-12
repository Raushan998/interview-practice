class CreateSubjectUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :subject_users do |t|
      t.references :subject
      t.references :user
      t.timestamps
    end
  end
end
