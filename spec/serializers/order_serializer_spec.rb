require 'rails_helper'

RSpec.describe OrderSerializer do
  subject { described_class.new(order).as_json }

  let(:first_product) { create(:product) }
  let(:second_product) { create(:product) }

  let!(:order) do
    order = create(:order, date: Date.new(2025, 05, 20))

    order.order_products << create(:order_product, product: first_product, value: 500.50)
    order.order_products << create(:order_product, product: second_product, value: 500.50)

    order
  end

  it 'serializes order correctly' do
    expect(subject).to eq(
      order_id: order.id,
      total: '1001.00',
      date: '2025-05-20',
      products: [
        { product_id: first_product.id, value: '500.50' },
        { product_id: second_product.id, value: '500.50' }
      ]
    )
  end
end
