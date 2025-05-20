class OrderSerializer < ActiveModel::Serializer
  attributes :order_id, :total, :date, :products

  def order_id
    object.id
  end

  def total
    object.order_products.sum(&:value).round(2).to_s
  end

  def date
    object.date.strftime('%Y-%m-%d')
  end

  def products
    object.order_products.map do |op|
      {
        product_id: op.product_id,
        value: format('%.2f', op.value)
      }
    end
  end
end
