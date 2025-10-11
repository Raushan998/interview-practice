class CreateOrganisationUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :organisation_users do |t|
      t.references :user
      t.references :organisation
      t.timestamps
    end
  end
end
