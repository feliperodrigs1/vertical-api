module Api
  module V1
    class UserOrdersController < ApplicationController
      def index
        filtered_orders = filter(Order.includes(:user, :order_products))
        users_ids = filtered_orders.pluck(:user_id).uniq
        users = User.where(id: users_ids)

        render json: users, each_serializer: UserSerializer, orders: filtered_orders
      end

      private

      def filter(scope)
        scope = scope.where(id: params[:order_id]) if params[:order_id].present?
      
        if params[:start_date].present? && params[:end_date].present?
          start_date = Date.parse(params[:start_date])
          end_date   = Date.parse(params[:end_date])
      
          scope = scope.where(date: start_date..end_date)
        end
      
        scope
      end
    end
  end
end
