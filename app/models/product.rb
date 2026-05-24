class Product < ApplicationRecord
  belongs_to :category

  validates :title, :author, presence: true
  validates :price_cents, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :slug, presence: true, uniqueness: true
  validates :installments, numericality: { only_integer: true, greater_than: 0 }

  before_validation :ensure_slug

  scope :in_stock, -> { where("stock > 0") }
  scope :recent,   -> { order(created_at: :desc) }

  def to_param
    slug
  end

  def price
    price_cents.to_f / 100
  end

  def original_price
    original_price_cents.to_f / 100 if original_price_cents.present?
  end

  def discount_pct
    return nil if original_price_cents.blank? || original_price_cents <= price_cents
    ((1.0 - price_cents.to_f / original_price_cents) * 100).round
  end

  private

  def ensure_slug
    base = [title, author].compact.join("-")
    self.slug = base.to_s.parameterize if slug.blank? && base.present?
  end
end
