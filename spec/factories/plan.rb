FactoryBot.define do
  factory :plan do
    store
    name { "2時間" }
    duration_minutes { 120 }

    trait :time_range do
      duration_minutes { nil }
      start_time { "12:00" }
      end_time { "18:00" }
    end
  end
end
