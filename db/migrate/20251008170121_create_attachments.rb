class CreateAttachments < ActiveRecord::Migration[7.2]
  def change
    create_table :attachments do |t|
      t.string :url
      t.references :attachmentable, polymorphic: true
      t.timestamps
    end
  end
end
