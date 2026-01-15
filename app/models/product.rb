class Product < ApplicationRecord
  has_many :order_items, dependent: :destroy
  has_many :orders, through: :order_items

  def price_dollars
    price_cents / 100.0
  end
end
