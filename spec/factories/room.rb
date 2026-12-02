FactoryBot.define do
  factory :room do
    store
    name { "101" }
    min_capacity { 2 }
    max_capacity { 4 }
  end
end
