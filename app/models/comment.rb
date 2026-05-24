class Comment < ApplicationRecord
  belongs_to :product

  validates :nickname, presence: true, length: { maximum: 40 }
  validates :body,     presence: true, length: { maximum: 600 }

  scope :recent, -> { order(created_at: :desc) }
end
