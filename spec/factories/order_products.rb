FactoryBot.define do
  factory :order_product do
    order
    product
    value { 123.0 }
  end
end
