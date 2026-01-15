class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  def subtotal_cents
    quantity * unit_price_cents
  end

  def subtotal_dollars
    subtotal_cents / 100.0
  end

  def unit_price_dollars
    unit_price_cents / 100.0
  end
end
