class Order < ApplicationRecord
  CART = 'cart'.freeze
  COMPLETED = 'completed'.freeze

  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  scope :cart, -> { where(status: CART) }
  scope :completed, -> { where(status: COMPLETED) }

  def cart?
    status == CART
  end

  def completed?
    status == COMPLETED
  end

  def total_cents
    order_items.sum { |item| item.subtotal_cents }
  end

  def total_dollars
    total_cents / 100.0
  end

  def items_count
    order_items.sum(:quantity)
  end

  def checkout!
    update!(status: COMPLETED)
  end
end
