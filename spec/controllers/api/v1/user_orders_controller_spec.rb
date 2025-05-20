require 'rails_helper'

RSpec.describe 'Api::V1::UserOrders', type: :request do
  describe 'GET /api/v1/user_orders' do
    let(:user) { create(:user, name: 'John Doe') }
    let(:first_product) { create(:product) }
    let(:second_product) { create(:product) }

    let!(:order) do
      order = create(:order, user: user, date: Date.new(2025, 05, 20))

      order.order_products << create(:order_product, product: first_product, value: 500.50)
      order.order_products << create(:order_product, product: second_product, value: 500.50)

      order
    end

    it 'returns users with their orders and products' do
      get '/api/v1/user_orders'

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)

      expect(json[0]['name']).to eq('John Doe')
      expect(json[0]['orders'].length).to eq(1)
      expect(json[0]['orders'][0]['products'].length).to eq(2)
      expect(json[0]['orders'][0]['total']).to eq('1001.00')
    end
  end
end
