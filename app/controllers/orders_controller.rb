class OrdersController < ApplicationController
  def show
    @order = current_user.orders.completed.find(params[:id])
    @order_items = @order.order_items.includes(:product)
  end
end
