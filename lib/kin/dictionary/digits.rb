# frozen_string_literal: true

# Kin::Dictionary::Digits
module Kin
  module Dictionary
    class Digits
      class Base
        SEGMENTS = [].freeze
      end

      class Zero < Base
        SEGMENTS = [
          ' _ ',
          '| |',
          '|_|'
        ].freeze
        def self.value = 0
      end

      class One < Base
        SEGMENTS = [
          '   ',
          '  |',
          '  |'
        ].freeze
        def self.value = 1
      end

      class Two < Base
        SEGMENTS = [
          ' _ ',
          ' _|',
          '|_ '
        ].freeze
        def self.value = 2
      end

      class Three < Base
        SEGMENTS = [
          ' _ ',
          ' _|',
          ' _|'
        ].freeze
        def self.value = 3
      end

      class Four < Base
        SEGMENTS = [
          '   ',
          '|_|',
          '  |'
        ].freeze
        def self.value = 4
      end

      class Five < Base
        SEGMENTS = [
          ' _ ',
          '|_ ',
          ' _|'
        ].freeze
        def self.value = 5
      end

      class Six < Base
        SEGMENTS = [
          ' _ ',
          '|_ ',
          '|_|'
        ].freeze
        def self.value = 6
      end

      class Seven < Base
        SEGMENTS = [
          ' _ ',
          '  |',
          '  |'
        ].freeze
        def self.value = 7
      end

      class Eight < Base
        SEGMENTS = [
          ' _ ',
          '|_|',
          '|_|'
        ].freeze
        def self.value = 8
      end

      class Nine < Base
        SEGMENTS = [
          ' _ ',
          '|_|',
          ' _|'
        ].freeze
        def self.value = 9
      end

      class Unknown < Base
        def self.value = '?'
      end

      DIGITS = {
        Zero::SEGMENTS => Zero,
        One::SEGMENTS => One,
        Two::SEGMENTS => Two,
        Three::SEGMENTS => Three,
        Four::SEGMENTS => Four,
        Five::SEGMENTS => Five,
        Six::SEGMENTS => Six,
        Seven::SEGMENTS => Seven,
        Eight::SEGMENTS => Eight,
        Nine::SEGMENTS => Nine
      }.freeze

      # Kin::Dictionary::Digits.for_digit
      def self.for_digit(digit)
        DIGITS.fetch(digit.to_a, Unknown)
      end
    end
  end
end
