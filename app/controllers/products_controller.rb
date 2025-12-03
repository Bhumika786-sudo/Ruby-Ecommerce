class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category).all

    if params[:search].present?
      @products = @products.where("title ILIKE ? OR description ILIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
    end

    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end

    if params[:on_sale].present?
      @products = @products.where(is_on_sale: true)
    end

    if params[:new].present?
      @products = @products.where("created_at >= ?", 3.days.ago)
    end

    @products = @products.page(params[:page]).per(10)
    @categories = Category.all
  end

  def show
    @product = Product.find(params[:id])
  end
end
