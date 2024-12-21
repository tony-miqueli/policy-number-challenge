# frozen_string_literal: true

FactoryBot.define do
  factory :top_segment_zero, class: 'Kin::Segment' do
    initialize_with { new(' _ ') }
  end

  factory :middle_segment_zero, class: 'Kin::Segment' do
    initialize_with { new('| |') }
  end

  factory :bottom_segment_zero, class: 'Kin::Segment' do
    initialize_with { new('|_|') }
  end
end
