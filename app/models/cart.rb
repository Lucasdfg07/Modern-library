class Cart < ApplicationRecord
  has_many :line_items, dependent: :destroy
  has_many :products, through: :line_items

  validates :session_token, presence: true, uniqueness: true

  def add_product(product, quantity: 1)
    quantity = quantity.to_i.clamp(1, [product.stock, 99].min)
    item = line_items.find_or_initialize_by(product: product)
    item.quantity = (item.persisted? ? item.quantity : 0) + quantity
    item.save!
    item
  end

  def total_items
    line_items.sum(:quantity)
  end

  def subtotal_cents
    line_items.includes(:product).sum { |li| li.quantity * li.product.price_cents }
  end
end
