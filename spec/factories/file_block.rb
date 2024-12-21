# frozen_string_literal: true

FactoryBot.define do
  factory :block_zeroes, class: 'Kin::FileBlock' do
    initialize_with do
      new([
            ' _  _  _  _  _  _  _  _  _ ',
            '| || || || || || || || || |',
            '|_||_||_||_||_||_||_||_||_|',
            '                           '
          ], 0)
    end
  end
end
