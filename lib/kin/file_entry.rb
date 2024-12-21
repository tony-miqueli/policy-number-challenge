# frozen_string_literal: true

require 'active_support'
require 'active_support/core_ext/module/delegation'
require_relative 'error'
# Kin::FileEntry
# This class represents a file entry, which is constructed from a Kin::FileBlock.
# It processes the block into three lines (top, middle, bottom) and generates associated digits.
module Kin
  class FileEntry
    # Custom error class for invalid input
    # Kin::FileEntry::InputError
    class InputError < Kin::Error
      def initialize
        super('Invalid input. Input must be a valid Block.')
      end
    end

    delegate :d1, :d2, :d3, :d4, :d5, :d6, :d7, :d8, :d9, to: :digits
    attr_reader :top, :middle, :bottom, :digits

    # Initializes the FileEntry with a Kin::FileBlock, validates the input, and processes it into lines and digits.
    #
    # @param block [Kin::FileBlock] The file block used to construct this file entry.
    # @raise [Kin::ServiceError] If the block is not an instance of Kin::FileBlock.
    def initialize(block)
      # Validates that the provided block is an instance of Kin::FileBlock. Raises an error otherwise.
      raise InputError unless block.instance_of?(Kin::FileBlock)

      @top    = Kin::Line.new(block.top)
      @middle = Kin::Line.new(block.middle)
      @bottom = Kin::Line.new(block.bottom)
      @digits = Kin::Digits.new([
                                  Kin::Digit.new(*segments_ary(0)),
                                  Kin::Digit.new(*segments_ary(1)),
                                  Kin::Digit.new(*segments_ary(2)),
                                  Kin::Digit.new(*segments_ary(3)),
                                  Kin::Digit.new(*segments_ary(4)),
                                  Kin::Digit.new(*segments_ary(5)),
                                  Kin::Digit.new(*segments_ary(6)),
                                  Kin::Digit.new(*segments_ary(7)),
                                  Kin::Digit.new(*segments_ary(8))
                                ])
    end

    private

    # Private helper method that extracts the i-th segment from the top, middle, and bottom lines.
    #
    # @param i [Integer] The index of the segment to extract.
    # @return [Array] An array containing the i-th segment from the top, middle, and bottom lines.
    def segments_ary(i)
      [
        top.segments[i],
        middle.segments[i],
        bottom.segments[i]
      ]
    end
  end
end
