require 'rails_helper'

RSpec.describe UserSerializer, type: :serializer do
  subject { described_class.new(user, orders: [order]).as_json }

  let(:user) { create(:user, name: 'John Doe') }
  let(:first_product) { create(:product) }
  let(:second_product) { create(:product) }

  let!(:order) do
    order = create(:order, user: user, date: Date.new(2025, 5, 20))

    order.order_products << create(:order_product, product: first_product, value: 500.50)
    order.order_products << create(:order_product, product: second_product, value: 500.50)

    order
  end

  it 'serializes user with filtered orders correctly' do
    expected_json = {
      user_id: user.id,
      name: 'John Doe',
      orders: [
        {
          order_id: order.id,
          total: '1001.00',
          date: '2025-05-20',
          products: [
            { product_id: first_product.id, value: '500.50' },
            { product_id: second_product.id, value: '500.50' }
          ]
        }
      ]
    }

    expect(subject).to eq(expected_json)
  end
end
