FactoryBot.define do
  factory :user do
    sequence(:email) { |number| "user#{number}@example.com" }
    password { "password123" }
  end

  factory :website do
    user
    name { "Example" }
    sequence(:url) { |number| "https://site#{number}.example.com" }
  end

  factory :daily_metric do
    website
    sequence(:date) { |number| Date.new(2026, 1, 1) + number }
    impressions { 1000 }
    clicks { 50 }
    average_position { 8.2 }
  end
end
