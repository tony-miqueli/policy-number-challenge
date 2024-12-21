# frozen_string_literal: true

# Kin::FileBlock
# Represents a block of data extracted from a specific section of an array of lines.
# Each block consists of a top, middle, and bottom segment, and ensures input validity during initialization.
require_relative 'error'
module Kin
  class FileBlock
    # Constants defining the expected sizes for lines and block segments.
    LINES_SIZE = 4  # Number of lines required to create a valid block
    BLOCK_SIZE = 3  # Number of lines that make up the block (top, middle, bottom)

    # Custom error class for invalid input
    class InputLinesTypeError < Kin::Error
      def initialize
        super('Invalid lines. Input must be an Array.')
      end
    end

    class InputIndexTypeError < Kin::Error
      def initialize
        super('Invalid index. Input must be an Integer.')
      end
    end

    class InputLinesSizeError < Kin::Error
      def initialize
        super("Invalid lines. Lines must have at least #{LINES_SIZE} elements starting from index.")
      end
    end

    # @top, @middle, and @bottom represent the three lines that make up the block.
    attr_reader :top, :middle, :bottom

    # Initializes a new FileBlock object, extracting and validating lines from the input array.
    #
    # @param lines [Array<String>] The array of lines to extract the block from.
    # @param index [Integer] The starting index in the lines array to create the block.
    #
    # @raise [Kin::ServiceError] If:
    #   - `lines` is not an Array.
    #   - `index` is not an Integer.
    #   - There are fewer than LINES_SIZE elements starting from the given index.
    def initialize(lines, index)
      raise InputLinesTypeError unless lines.is_a?(Array)
      raise InputIndexTypeError unless index.is_a?(Integer)
      raise InputLinesSizeError unless lines[index, LINES_SIZE]&.size == LINES_SIZE

      # Extract the top, middle, and bottom lines from the input array.
      @top, @middle, @bottom = lines[index, LINES_SIZE].first(BLOCK_SIZE)
    end
  end
end
