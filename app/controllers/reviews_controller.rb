class ReviewsController < ApplicationController
  def create
    @product = Product.find_by!(slug: params[:product_slug])
    @review  = @product.reviews.build(review_params)
    if @review.save
      redirect_to product_path(@product.slug, anchor: "avaliacoes"),
                  notice: "Avaliação enviada. Obrigado!"
    else
      redirect_to product_path(@product.slug, anchor: "avaliacoes"),
                  alert: @review.errors.full_messages.to_sentence
    end
  end

  private

  def review_params
    params.require(:review).permit(:nickname, :rating, :title, :body)
  end
end
