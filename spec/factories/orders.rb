FactoryBot.define do
  factory :order do
    user
    date { Date.today }
  end
end
