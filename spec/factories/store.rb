FactoryBot.define do
  factory :store do
    name { "テスト店舗" }
    sequence(:email) { |n| "example#{n}@email.com" }
    password { "password" }
    open_time { "9:00" }
    close_time { "5:00" }
  end
end
