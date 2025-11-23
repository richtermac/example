class CreatePhones < ActiveRecord::Migration[8.1]
  def change
    create_table :phones do |t|
      t.string :number
      t.references :client, null: false, foreign_key: true

      t.timestamps
    end
  end
end
