FactoryBot.define do
  factory :store do
    name { "テスト店舗" }
    email { "example@email.com" }
    password { "password" }
    open_time { "9:00" }
    close_time { "5:00" }
  end
end
