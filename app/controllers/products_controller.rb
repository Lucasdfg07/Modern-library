class ProductsController < ApplicationController
  def index
    @query = params[:q].to_s.strip
    @products = Product.includes(:category).recent
    if @query.present?
      term = "%#{@query.downcase}%"
      @products = @products.where("LOWER(title) LIKE ? OR LOWER(author) LIKE ?", term, term)
    end
  end

  def show
    @product = Product.includes(:category).find_by!(slug: params[:slug])
  end
end
