class CategoriesController < ApplicationController
  def index
    @categories = Category.ordered.includes(:products)
  end

  def show
    @category = Category.find_by!(slug: params[:slug])
    @products = @category.products.recent
  end
end
