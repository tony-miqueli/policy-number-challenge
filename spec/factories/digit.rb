# frozen_string_literal: true

FactoryBot.define do
  factory :digit_zero, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Zero::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_one, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::One::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_two, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Two::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_three, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Three::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_four, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Four::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_five, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Five::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_six, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Six::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_seven, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Seven::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_eight, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Eight::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end

  factory :digit_nine, class: 'Kin::Digit' do
    top_str, mid_str, bot_str = Kin::Dictionary::Digits::Nine::SEGMENTS
    top = Kin::Segment.new(top_str)
    mid = Kin::Segment.new(mid_str)
    bot = Kin::Segment.new(bot_str)

    initialize_with { new(top, mid, bot) }
  end
end
