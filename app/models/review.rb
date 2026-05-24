class Review < ApplicationRecord
  belongs_to :product

  validates :nickname, presence: true, length: { maximum: 40 }
  validates :body,     presence: true, length: { maximum: 1000 }
  validates :rating,   inclusion: { in: 1..5 }

  scope :recent, -> { order(created_at: :desc) }
end
