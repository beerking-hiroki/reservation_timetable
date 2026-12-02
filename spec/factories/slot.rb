FactoryBot.define do
  factory :slot do
    room
    kind { :walk_in }
    start_at { Time.zone.local(2026, 12, 1, 12, 0) }
    end_at { start_at + 2.hours }
  end
end
