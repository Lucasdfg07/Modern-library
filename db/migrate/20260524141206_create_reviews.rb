class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.references :product, null: false, foreign_key: true
      t.string  :nickname, null: false
      t.integer :rating,   null: false
      t.string  :title
      t.text    :body,     null: false
      t.timestamps
    end
  end
end
