# frozen_string_literal: true

# Kin::Digits
# This class represents a collection of exactly 9 Kin::Digit objects.
# It validates the input during initialization, provides methods to access
# individual digits, and can generate all possible permutations of digit variants.
require_relative 'error'
module Kin
  class Digits
    SIZE = 9

    # Custom error class for invalid input
    class InputError < Kin::Error
      def initialize
        super('Invalid digits. Must provide an array of exactly 9 Digit objects.')
      end
    end

    attr_reader :digits

    # Initializes a new Kin::Digits object with an array of Kin::Digit objects.
    # Validates that the input is an array of exactly 9 Kin::Digit objects.
    #
    # @param digits [Array<Kin::Digit>] An array containing exactly 9 Kin::Digit objects.
    #
    # @raise [Kin::ServiceError] If the input is not an array of 9 Kin::Digit objects.
    def initialize(digits)
      raise InputError unless digits.is_a?(Array) && (digits.size == SIZE) && (digits.all? do |d|
        d.is_a?(Kin::Digit)
      end)

      @digits = digits
    end

    # Convenience methods to access individual digits by their position.
    #
    # @return [Kin::Digit] The digit at the corresponding position.
    def d1 = digits.[](0)
    def d2 = digits.[](1)
    def d3 = digits.[](2)
    def d4 = digits.[](3)
    def d5 = digits.[](4)
    def d6 = digits.[](5)
    def d7 = digits.[](6)
    def d8 = digits.[](7)
    def d9 = digits.[](8)

    # Returns an array of Kin::Digits objects representing every possible permutation
    # of variants. Each digit can be either its original or one of its known variants.
    def variants
      # For each digit, build an array that includes the original digit plus its variants
      variant_sets = digits.map do |digit|
        [digit] + digit.to_known_variant_digits
      end

      # Calculate the Cartesian product of all variant sets.
      # variant_sets is an Array of Arrays, something like:
      # [ [d1, d1_variant1, d1_variant2],
      #   [d2, d2_variant1],
      #   ...
      #   [d9, d9_variant1, ...] ]

      # Use Array#product to compute the combinations.
      # Start with the first set and product with the rest:
      all_combinations = variant_sets[0].product(*variant_sets[1..])

      # For each combination, instantiate a new Kin::Digits
      all_combinations.map { |combo| self.class.new(combo) }
    end
  end
end
