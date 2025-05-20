require 'rails_helper'

RSpec.describe 'Api::V1::UserOrders', type: :request do
  describe 'GET /api/v1/user_orders' do
    let(:user) { create(:user, name: 'John Doe') }
    let(:first_product) { create(:product) }
    let(:second_product) { create(:product) }

    let!(:order) do
      order = create(:order, user: user, date: Date.new(2025, 5, 20))
      order.order_products << create(:order_product, product: first_product, value: 500.50)
      order.order_products << create(:order_product, product: second_product, value: 500.50)
      order
    end

    let!(:another_order_outside_range) do
      create(:order, user: user, date: Date.new(2023, 1, 1))
    end

    context 'without filters' do
      it 'returns all orders for the user' do
        get '/api/v1/user_orders'

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)

        expect(json[0]['name']).to eq('John Doe')
        expect(json[0]['orders'].length).to eq(2)
        expect(json[0]['orders'].first['products'].length).to eq(2)
        expect(json[0]['orders'].first['total']).to eq('1001.00')
      end
    end

    context 'with date range filter' do
      it 'returns only orders within the date range' do
        get '/api/v1/user_orders', params: {
          start_date: '2025-01-01',
          end_date: '2025-12-31'
        }

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)

        expect(json[0]['orders'].length).to eq(1)
        expect(json[0]['orders'][0]['order_id']).to eq(order.id)
      end
    end

    context 'with specific order_id filter' do
      it 'returns only the order matching the order_id' do
        get '/api/v1/user_orders', params: { order_id: order.id }

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)

        expect(json[0]['orders'].length).to eq(1)
        expect(json[0]['orders'][0]['order_id']).to eq(order.id)
        expect(json[0]['orders'][0]['products'].length).to eq(2)
      end
    end
  end
end
