class CartsController < ApplicationController
  def show
    @cart = current_user.current_cart
    @order_items = @cart.order_items.includes(:product)
  end

  def checkout
    @cart = current_user.current_cart

    if @cart.order_items.empty?
      redirect_to cart_path, alert: "Your cart is empty!"
      return
    end

    @cart.checkout!
    redirect_to order_path(@cart), notice: "Order placed successfully! Thank you for your purchase."
  end
end
