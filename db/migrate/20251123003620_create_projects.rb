class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name
      t.string :domain
      t.text :info
      t.date :date_started
      t.date :date_finished
      t.text :chat_history
      t.decimal :price
      t.decimal :tip
      t.integer :review_score
      t.integer :position
      t.references :client, null: false, foreign_key: true

      t.timestamps
    end
  end
end
