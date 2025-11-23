class CreateEmails < ActiveRecord::Migration[8.1]
  def change
    create_table :emails do |t|
      t.string :address
      t.references :client, null: false, foreign_key: true

      t.timestamps
    end
  end
end
