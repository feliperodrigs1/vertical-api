class OrdersProcessor
  def initialize(file)
    @file = file
    @errors = []
  end

  def self.call(file)
    new(file).call
  end

  def call
    ActiveRecord::Base.transaction do
      file.each_line.with_index do |line, index|
        create_or_update_data(line)
      rescue => e
        @errors << "Erro na linha #{index}: #{e.message}"
      end
    end
  
    [@errors.empty?, @errors]
  end

  private

  attr_accessor :file

  def create_or_update_data(line)
    data = parse_line(line)

    user = User.find_or_create_by(id: data[:user_id]) do |u|
      u.name = data[:user_name]
    end

    order = Order.find_or_create_by(id: data[:order_id]) do |o|
      o.user = user
      o.date = data[:date]
    end

    product = Product.find_or_create_by(id: data[:product_id])

    OrderProduct.find_or_create_by(order_id: order.id, product_id: product.id) do |op|
      op.value = data[:value]
    end
  end

  def parse_line(line)
    {
      user_id:     line[0..9].to_i,
      user_name:   line[10..54].strip,
      order_id:    line[55..64].to_i,
      product_id:  line[65..74].to_i,
      value:       line[75..86].strip.to_f,
      date:        Date.strptime(line[87..94], '%Y%m%d')
    }
  end
end
