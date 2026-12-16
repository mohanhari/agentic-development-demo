FactoryBot.define do
  factory :user do
    sequence(:name) { |n| "User #{n}" }
    sequence(:email) { |n| "user#{n}@example.com" }
  end

  factory :project do
    name { "Website redesign" }
    description { "New marketing site" }
    association :owner, factory: :user
  end

  factory :task do
    title { "Write the copy" }
    project

    trait :completed do
      completed_at { 1.day.ago }
    end
  end
end
