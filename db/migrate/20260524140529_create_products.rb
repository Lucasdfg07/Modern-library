class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.references :category, null: false, foreign_key: true
      t.string  :title,                null: false
      t.string  :author,               null: false
      t.string  :publisher
      t.text    :description
      t.string  :isbn
      t.integer :pages
      t.integer :price_cents,          null: false, default: 0
      t.integer :original_price_cents
      t.integer :installments,         null: false, default: 12
      t.integer :stock,                null: false, default: 50
      t.boolean :free_shipping,        null: false, default: true
      t.string  :cover_url
      t.string  :slug,                 null: false
      t.timestamps
    end
    add_index :products, :slug, unique: true
  end
end
