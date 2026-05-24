class HomeController < ApplicationController
  def index
    @categories = Category.ordered
    @featured   = Product.includes(:category).recent.limit(12)
  end
end
