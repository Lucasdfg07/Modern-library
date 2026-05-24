class CartsController < ApplicationController
  # Stubs to make routes valid before Story 1.7 implementation.
  def show
    redirect_to root_path, notice: "Carrinho ainda não implementado."
  end

  def add_item
    redirect_to(request.referer || root_path, notice: "Carrinho ainda não disponível.")
  end

  def update_item
    redirect_to root_path
  end

  def remove_item
    redirect_to root_path
  end
end
