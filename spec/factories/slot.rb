FactoryBot.define do
  factory :slot do
    room
    kind { :walk_in }
    start_at { Time.zone.local(2026, 12, 1, 12, 0) }
    end_at { start_at + 2.hours }

    trait :reservation do
      name { "テスト名" }
      tel { "09000000000" }
      headcount { 2 }
      kind { :reservation }
      plan
    end
  end
end
