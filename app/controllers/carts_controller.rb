class CartsController < ApplicationController
  def show
    @cart = current_cart
    @line_items = @cart.line_items.includes(:product).order(:id)
  end

  def add_item
    product  = Product.find(params[:product_id])
    quantity = params[:quantity].to_i
    quantity = 1 if quantity <= 0
    current_cart.add_product(product, quantity: quantity)
    redirect_to cart_path, notice: "#{product.title} adicionado ao carrinho."
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Produto inválido."
  end

  def update_item
    item = current_cart.line_items.find(params[:line_item_id])
    qty = params[:quantity].to_i
    if qty <= 0
      item.destroy
      redirect_to cart_path, notice: "Item removido."
    else
      max = [item.product.stock, 99].min
      item.update(quantity: qty.clamp(1, max))
      redirect_to cart_path, notice: "Quantidade atualizada."
    end
  rescue ActiveRecord::RecordNotFound
    redirect_to cart_path, alert: "Item não encontrado."
  end

  def remove_item
    item = current_cart.line_items.find(params[:line_item_id])
    title = item.product.title
    item.destroy
    redirect_to cart_path, notice: "#{title} removido do carrinho."
  rescue ActiveRecord::RecordNotFound
    redirect_to cart_path
  end
end
