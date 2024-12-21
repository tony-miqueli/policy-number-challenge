# frozen_string_literal: true

FactoryBot.define do
  factory :digits_valid, class: 'Kin::Digits' do
    d1 { build(:digit_one) }
    d2 { build(:digit_two) }
    d3 { build(:digit_three) }
    d4 { build(:digit_four) }
    d5 { build(:digit_five) }
    d6 { build(:digit_six) }
    d7 { build(:digit_seven) }
    d8 { build(:digit_eight) }
    d9 { build(:digit_nine) }

    initialize_with { new([d1, d2, d3, d4, d5, d6, d7, d8, d9]) }
  end
  factory :digits_invalid_ones, class: 'Kin::Digits' do
    d1 { build(:digit_one) }
    d2 { build(:digit_one) }
    d3 { build(:digit_one) }
    d4 { build(:digit_one) }
    d5 { build(:digit_one) }
    d6 { build(:digit_one) }
    d7 { build(:digit_one) }
    d8 { build(:digit_one) }
    d9 { build(:digit_one) }

    initialize_with { new([d1, d2, d3, d4, d5, d6, d7, d8, d9]) }
  end
  factory :digits_invalid_twoes, class: 'Kin::Digits' do
    d1 { build(:digit_two) }
    d2 { build(:digit_two) }
    d3 { build(:digit_two) }
    d4 { build(:digit_two) }
    d5 { build(:digit_two) }
    d6 { build(:digit_two) }
    d7 { build(:digit_two) }
    d8 { build(:digit_two) }
    d9 { build(:digit_two) }

    initialize_with { new([d1, d2, d3, d4, d5, d6, d7, d8, d9]) }
  end
end
