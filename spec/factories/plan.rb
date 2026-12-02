FactoryBot.define do
  factory :plan do
    store
    name { "2時間" }
    duration_minutes { 120 }
  end
end
