module ApplicationHelper
  def format_price(cents)
    return "R$ 0,00" if cents.blank?
    integer, decimal = cents.divmod(100)
    formatted_integer = integer.to_s.reverse.scan(/\d{1,3}/).join(".").reverse
    "R$ #{formatted_integer},#{decimal.to_s.rjust(2, '0')}"
  end

  def cart_count
    return 0 unless defined?(current_cart) && current_cart
    current_cart.total_items
  rescue StandardError
    0
  end

  def cart_path_if_available
    cart_path if respond_to?(:cart_path)
  end

  def search_path_if_available
    respond_to?(:search_path) ? search_path : root_path
  end

  def installment_text(price_cents, installments = 12)
    return nil if price_cents.blank? || installments.to_i < 2
    per = price_cents.to_f / installments
    "em #{installments}× de #{format_price(per.round)} sem juros"
  end

  def render_stars(rating, size: :sm, with_count: nil)
    rating = rating.to_f
    full = rating.floor
    half = (rating - full) >= 0.5
    pixel = { sm: 14, md: 18, lg: 24 }[size] || 14
    out = +"<span class=\"inline-flex items-center gap-0.5 text-yellow-500\" aria-label=\"#{rating} estrelas\">"
    5.times do |i|
      label = i < full ? :full : (i == full && half ? :half : :empty)
      out << star_svg(label, pixel)
    end
    out << "</span>"
    if with_count
      out << "<span class=\"ml-1 text-[12px] text-ml-muted\">(#{with_count})</span>"
    end
    out.html_safe
  end

  private

  def star_svg(label, pixel)
    fill = case label
           when :full then "currentColor"
           when :half then "url(#half)"
           else            "none"
           end
    stroke = label == :empty ? "currentColor" : "none"
    half_def = label == :half ?
      %(<defs><linearGradient id="half"><stop offset="50%" stop-color="currentColor"/><stop offset="50%" stop-color="white" stop-opacity="0"/></linearGradient></defs>) : ""
    %(<svg width="#{pixel}" height="#{pixel}" viewBox="0 0 24 24" fill="#{fill}" stroke="#{stroke}" stroke-width="1.5">#{half_def}<polygon points="12,2 15.09,8.26 22,9.27 17,14.14 18.18,21.02 12,17.77 5.82,21.02 7,14.14 2,9.27 8.91,8.26"/></svg>)
  end
end
