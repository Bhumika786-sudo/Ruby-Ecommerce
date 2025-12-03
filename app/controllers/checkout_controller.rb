class CheckoutController < ApplicationController
  before_action :authenticate_user!

  def new
    @provinces = Province.all
    @cart_items = Product.find(session[:cart].keys).map do |product|
      { product: product, quantity: session[:cart][product.id.to_s] }
    end
    @subtotal = @cart_items.sum { |item| item[:product].price * item[:quantity] }
  end

  def create
    # In a real app, we would handle Stripe payment here.
    # For this implementation, we'll simulate a successful payment if a token is present or just proceed.
    # Since we are using Stripe Elements, we usually get a payment_intent_id or token.
    
    # Calculate Taxes
    province = Province.find(params[:province_id])
    cart_items = Product.find(session[:cart].keys).map do |product|
      { product: product, quantity: session[:cart][product.id.to_s] }
    end
    subtotal = cart_items.sum { |item| item[:product].price * item[:quantity] }
    
    gst = subtotal * province.gst_rate
    pst = subtotal * province.pst_rate
    hst = subtotal * province.hst_rate
    total = subtotal + gst + pst + hst

    # Create Order
    order = current_user.orders.build(
      status: "paid",
      total_price: total,
      gst: gst,
      pst: pst,
      hst: hst,
      stripe_payment_id: "simulated_#{SecureRandom.hex(10)}" # Placeholder
    )

    if order.save
      cart_items.each do |item|
        order.order_items.create(
          product: item[:product],
          quantity: item[:quantity],
          price: item[:product].price # Snapshot price
        )
      end
      
      session[:cart] = nil
      redirect_to success_checkout_index_path, notice: "Order placed successfully!"
    else
      redirect_to new_checkout_path, alert: "Something went wrong."
    end
  end

  def success
  end

  def cancel
  end
end
