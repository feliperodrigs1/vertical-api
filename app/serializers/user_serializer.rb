class UserSerializer < ActiveModel::Serializer
  attributes :user_id, :name, :orders

  def user_id
    object.id
  end

  def orders
    orders = @instance_options[:orders]
    user_orders = orders.select { |o| o.user_id == object.id }

    user_orders.map do |order|
      OrderSerializer.new(order, scope: scope, root: false).as_json
    end
  end
end
