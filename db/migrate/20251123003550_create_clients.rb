class CreateClients < ActiveRecord::Migration[8.1]
  def change
    create_table :clients do |t|
      t.string :name
      t.string :fiverr_username
      t.text :info
      t.text :chat_history
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
