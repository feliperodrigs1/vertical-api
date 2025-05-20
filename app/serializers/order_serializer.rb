class OrderSerializer < ActiveModel::Serializer
  attributes :order_id, :total, :date, :products

  def order_id
    object.id
  end

  def total
    format('%.2f', object.order_products.sum(&:value))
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
