class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :orders, dependent: :destroy
  has_many :order_items, through: :orders

  validates :name, presence: true
  validates :country, presence: true

  def current_cart
    orders.cart.first_or_create!
  end

  def cart_items_count
    current_cart.items_count
  end
end
