# frozen_string_literal: true

# Kin::PolicyNumber
# Represents a policy number consisting of 9 digits.
# This class provides methods for validating, resolving, and handling ambiguous or erroneous policy numbers.
# It includes nested classes for specific resolved or ambiguous states.
require_relative 'error'
module Kin
  class PolicyNumber
    # Custom error class for invalid input
    class InputError < Kin::Error
      def initialize
        super('Invalid digits. Expecting type Digits.')
      end
    end

    # Nested class representing a resolved policy number.
    class Resolved < PolicyNumber
      # Creates a resolved policy number from another policy number.
      #
      # @param policy_number [Kin::PolicyNumber] The policy number to resolve.
      # @return [Kin::PolicyNumber::Resolved] A resolved policy number instance.
      def self.for(policy_number)
        new(policy_number.digits)
      end

      # Returns an empty array, as no further variants are needed for resolved policy numbers.
      #
      # @return [Array] An empty array.
      def variants
        []
      end

      # Placeholder method for resolved policy numbers.
      def to_resolved; end
    end

    # Nested class representing an ambiguous policy number.
    class Ambiguous < Resolved
      # Returns the status for ambiguous policy numbers.
      #
      # @return [String] The string 'AMB'.
      def to_status
        'AMB'
      end
    end

    attr_reader :digits, :c1, :c2, :c3, :c4, :c5, :c6, :c7, :c8, :c9

    # Initializes a PolicyNumber object with the given digits.
    # Extracts the digit values into individual string characters.
    #
    # @param digits [Kin::Digits] The digits making up the policy number.
    # @raise [Kin::ServiceError] If the input is not an instance of Kin::Digits.
    def initialize(digits)
      raise InputError unless digits.instance_of?(Kin::Digits)

      @digits = digits
      @c1 = digits.d1.digit.value.to_s
      @c2 = digits.d2.digit.value.to_s
      @c3 = digits.d3.digit.value.to_s
      @c4 = digits.d4.digit.value.to_s
      @c5 = digits.d5.digit.value.to_s
      @c6 = digits.d6.digit.value.to_s
      @c7 = digits.d7.digit.value.to_s
      @c8 = digits.d8.digit.value.to_s
      @c9 = digits.d9.digit.value.to_s
    end

    # Checks if the policy number is erroneous.
    #
    # @return [Boolean] True if not valid and not ill-formed, otherwise false.
    def err?
      !checksum? && !ill?
    end

    # Checks if the policy number is ill-formed.
    #
    # @return [Boolean] True if it contains a '?', otherwise false.
    def ill?
      to_s.include?('?')
    end

    # Checks if the policy number is valid.
    #
    # @return [Boolean] True if the checksum is valid, otherwise false.
    def valid?
      checksum?
    end

    # Validates the policy number's checksum.
    #
    # @return [Boolean] True if the checksum is valid, otherwise false.
    def checksum?
      Kin::Checksum.new(digits).call
    end

    # Generates variants of the policy number based on digit variants.
    #
    # @return [Array<Kin::PolicyNumber>] An array of variant policy numbers.
    def variants
      digits.variants.map { |v| self.class.new(v) }
    end

    # Filters the variants to only include valid policy numbers.
    #
    # @return [Array<Kin::PolicyNumber>] An array of valid variants.
    def valid_variants
      variants.select(&:valid?)
    end

    # Returns the first valid variant, if it exists.
    #
    # @return [Kin::PolicyNumber, nil] The first valid variant or nil if none exist.
    def alternate
      valid_variants.first
    end

    # Checks if there is exactly one valid alternate.
    #
    # @return [Boolean] True if there is one valid alternate, otherwise false.
    def alternate?
      valid_variants.size == 1
    end

    # Checks if there are multiple valid alternates.
    #
    # @return [Boolean] True if there are multiple valid alternates, otherwise false.
    def alternates?
      valid_variants.size > 1
    end

    # Converts the policy number to its string representation.
    #
    # @return [String] The string representation of the policy number.
    def to_s
      "#{c1}#{c2}#{c3}#{c4}#{c5}#{c6}#{c7}#{c8}#{c9}"
    end

    # Returns the status of the policy number ('ERR', 'ILL', or nil).
    #
    # @return [String, nil] The status of the policy number.
    def to_status
      return 'ERR' if err?

      'ILL' if ill?
    end

    # Returns a summary of the policy number and its status.
    #
    # @return [String] A string summary of the policy number and its status.
    def to_summary
      "#{self} #{to_status}"
    end

    # Returns a detailed summary of the policy number, including resolved information.
    #
    # @return [String] A detailed summary of the policy number.
    def to_summary_and_resolved
      <<~SUMMARY.freeze

        #{to_summary}
        #{to_resolved.to_summary}

      SUMMARY
    end

    # Resolves the policy number into its final form.
    #
    # @return [Kin::PolicyNumber::Resolved, Kin::PolicyNumber::Ambiguous]
    #   A resolved or ambiguous policy number based on validity and alternates.
    def to_resolved
      # If it's invalid (err or ill):
      if err? || ill?
        # If there's exactly one alternate (alternate?):
        if alternate?
          return Kin::PolicyNumber::Resolved.for(alternate)
        # If there's more than one alternate (alternates?):
        elsif alternates?
          return Kin::PolicyNumber::Ambiguous.for(self)
        end
      end

      # Otherwise, just wrap this instance in a Resolved object
      Kin::PolicyNumber::Resolved.for(self)
    end
  end
end
