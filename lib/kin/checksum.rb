# frozen_string_literal: true

# Kin::Checksum
# This class is responsible for calculating and validating a checksum
# based on a specific formula. The checksum is derived from a series
# of digits and follows the modulo 11 validation rule.
module Kin
  class Checksum
    # @d1 through @d9 represent the individual digit values used in the checksum calculation.
    # These are initialized from the provided digits object.

    attr_reader :d1, :d2, :d3, :d4, :d5, :d6, :d7, :d8, :d9

    # Initializes the Checksum object with the values from the provided digits.
    # Assumes that `digits` has accessible digit values from d1 through d9.
    #
    # @param digits [Object] An object containing digit values (d1 to d9).
    def initialize(digits)
      raise Kin::PolicyNumber::InputError unless digits.instance_of?(Kin::Digits)
      
      # Assign digit values in reverse order for checksum calculation
      @d1 = digits.d9.digit.value
      @d2 = digits.d8.digit.value
      @d3 = digits.d7.digit.value
      @d4 = digits.d6.digit.value
      @d5 = digits.d5.digit.value
      @d6 = digits.d4.digit.value
      @d7 = digits.d3.digit.value
      @d8 = digits.d2.digit.value
      @d9 = digits.d1.digit.value
    end

    # Calls the checksum validation by calculating the checksum
    # and checking if it equals 0. Returns false if any exception occurs.
    #
    # @return [Boolean] True if the checksum is valid, false otherwise.
    def call
      calculate === 0
    rescue StandardError
      false
    end

    # Calculates the checksum value using the formula:
    # (d1 + (2 * d2) + (3 * d3) + ... + (9 * d9)) % 11
    #
    # @return [Integer] The result of the checksum calculation modulo 11.
    def calculate
      (
        d1 +
        (2 * d2) +
        (3 * d3) +
        (4 * d4) +
        (5 * d5) +
        (6 * d6) +
        (7 * d7) +
        (8 * d8) +
        (9 * d9)
      ) % 11
    end
  end
end
