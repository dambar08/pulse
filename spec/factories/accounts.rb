FactoryBot.define do
  factory :account do
    association :user
    name { "Example Account" }
    default_currency { "USD" }
  end
end
