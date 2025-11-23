class CreateScreenshots < ActiveRecord::Migration[8.1]
  def change
    create_table :screenshots do |t|
      t.string :page_name
      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
