FactoryBot.define do
  sequence :email do |n|
    "person#{n}@example.com"
  end

  factory :user do
    name {"Test User"}
    age {10}
    email
    password {"123456"}
  end


end
