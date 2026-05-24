class CreateComments < ActiveRecord::Migration[8.1]
  def change
    create_table :comments do |t|
      t.references :product, null: false, foreign_key: true
      t.string :nickname, null: false
      t.text   :body,     null: false
      t.timestamps
    end
  end
end
