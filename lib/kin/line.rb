# frozen_string_literal: true

# Kin::Line
# Represents a single line of input consisting of a fixed number of characters.
# The line can be divided into smaller segments for further processing.
require_relative 'error'
module Kin
  class Line
    # The expected length of the input line
    LENGTH = 27

    # Custom error class for invalid input
    class InputError < Kin::Error
      def initialize
        super("Invalid input. Input must be a String of exactly #{LENGTH} characters.")
      end
    end

    # Provides read-only access to the line's value
    attr_reader :value

    # Initializes a Line object with the given input string.
    # Validates that the input is a String of exactly 27 characters.
    #
    # @param input [String] The input string representing the line.
    # @raise [Kin::ServiceError] If the input is not a String of the expected length.
    def initialize(input)
      # Validate input length
      raise InputError unless input.is_a?(String) && input.length == LENGTH

      # Store the validated input string
      @value = input
    end

    # Divides the line into smaller segments, represented as Kin::Segment objects.
    # Uses the cached value if segments have already been calculated.
    #
    # @return [Array<Kin::Segment>] An array of Kin::Segment objects created from the line.
    def segments
      @segments ||= chunks.map do |chunk|
        Kin::Segment.new(chunk)
      end
    end

    private

    # Splits the line's value into chunks, where each chunk's size is defined by Kin::Segment::LENGTH.
    # This method ensures the line is divided evenly into manageable pieces for processing as segments.
    #
    # @return [Array<String>] An array of string chunks representing the segments of the line.
    def chunks
      value.scan(/.{#{Kin::Segment::LENGTH}}/)
    end
  end
end
