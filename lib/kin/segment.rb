# frozen_string_literal: true

# Kin::Segment
# Represents a segment of a line with a fixed length.
# A segment has a predefined set of valid values and can generate variant or alternate segments.
require_relative 'error'
module Kin
  class Segment
    # The length of each segment
    LENGTH = 3

    # Custom error class for invalid segment input
    class InputError < Kin::Error
      def initialize
        super('Invalid segment. Must be one of the predefined SEGMENTS.')
      end
    end

    attr_reader :value

    # Initializes a Segment object with the given input.
    # Validates that the input is one of the predefined valid segments.
    #
    # @param input [String] The input value representing the segment.
    # @raise [Kin::ServiceError] If the input is not in the predefined SEGMENTS list.
    def initialize(input)
      raise InputError unless Kin::Dictionary::Segments::SEGMENTS.include?(input)

      # Store the validated segment value
      @value = input
    end

    # Generates variant segments by creating new Segment objects for each alternate value.
    #
    # @return [Array<Kin::Segment>] An array of Segment objects representing the variants.
    def to_variants
      to_alternates.map do |alt|
        self.class.new(alt)
      end
    end

    # Retrieves alternate values for the current segment from the dictionary.
    #
    # @return [Array<String>] An array of alternate segment values.
    def to_alternates
      Kin::Dictionary::Segments.alternates(self)
    end
  end
end
