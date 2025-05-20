module Api
  module V1
    class UserOrdersController < ApplicationController
      def index
        users = User.includes(orders: [:order_products]).all
        render json: users, each_serializer: UserSerializer
      end
    end
  end
end
