class CartController < ApplicationController
  def show
    session[:cart] ||= {}
    @cart_items = []
    
    if session[:cart].present?
      products = Product.where(id: session[:cart].keys)
      products.each do |product|
        quantity = session[:cart][product.id.to_s]
        @cart_items << { product: product, quantity: quantity }
      end
    end
    
    @subtotal = @cart_items.sum { |item| item[:product].price * item[:quantity] }
  end

  def add_item
    product_id = params[:product_id].to_s
    quantity = params[:quantity].to_i
    quantity = 1 if quantity <= 0

    session[:cart] ||= {}
    session[:cart][product_id] ||= 0
    session[:cart][product_id] += quantity

    redirect_back(fallback_location: root_path, notice: "Added to cart!")
  end

  def remove_item
    product_id = params[:product_id].to_s
    session[:cart].delete(product_id)
    redirect_back(fallback_location: cart_path, notice: "Removed from cart.")
  end

  def update_quantity
    product_id = params[:product_id].to_s
    quantity = params[:quantity].to_i
    
    if quantity <= 0
      session[:cart].delete(product_id)
    else
      session[:cart][product_id] = quantity
    end
    
    redirect_back(fallback_location: cart_path, notice: "Cart updated.")
  end
end
