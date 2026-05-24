class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  before_action :set_categories_nav
  helper_method :current_cart

  private

  def current_cart
    @current_cart ||= begin
      session[:cart_token] ||= SecureRandom.uuid
      Cart.find_or_create_by!(session_token: session[:cart_token])
    end
  end

  def set_categories_nav
    @categories_nav = Rails.cache.fetch("categories_nav/v1", expires_in: 5.minutes) do
      Category.ordered.to_a
    end
  rescue StandardError
    @categories_nav = Category.ordered.to_a
  end
end
