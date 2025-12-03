class Product < ApplicationRecord
  belongs_to :category
  has_many :order_items, dependent: :destroy
  has_and_belongs_to_many :tags
  has_one_attached :image

  validates :title, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :stock_quantity, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
