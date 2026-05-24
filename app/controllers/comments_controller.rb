class CommentsController < ApplicationController
  def create
    @product = Product.find_by!(slug: params[:product_slug])
    @comment = @product.comments.build(comment_params)
    if @comment.save
      redirect_to product_path(@product.slug, anchor: "perguntas"),
                  notice: "Pergunta enviada."
    else
      redirect_to product_path(@product.slug, anchor: "perguntas"),
                  alert: @comment.errors.full_messages.to_sentence
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:nickname, :body)
  end
end
