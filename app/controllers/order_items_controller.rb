class OrderItemsController < ApplicationController
  def create
    @cart = current_user.current_cart
    @product = Product.find(params[:product_id])

    @order_item = @cart.order_items.find_by(product: @product)

    if @order_item
      @order_item.update!(quantity: @order_item.quantity + 1)
    else
      @order_item = @cart.order_items.create!(
        product: @product,
        quantity: 1,
        unit_price_cents: @product.price_cents
      )
    end

    redirect_to cart_path, notice: "#{@product.name} added to cart!"
  end

  def update
    @order_item = current_user.current_cart.order_items.find(params[:id])
    new_quantity = params[:order_item][:quantity].to_i

    if new_quantity <= 0
      @order_item.destroy
      redirect_to cart_path, notice: "Item removed from cart."
    else
      @order_item.update!(quantity: new_quantity)
      redirect_to cart_path, notice: "Cart updated."
    end
  end

  def destroy
    @order_item = current_user.current_cart.order_items.find(params[:id])
    product_name = @order_item.product.name
    @order_item.destroy

    redirect_to cart_path, notice: "#{product_name} removed from cart."
  end
end
