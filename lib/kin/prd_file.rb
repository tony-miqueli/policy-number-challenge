# frozen_string_literal: true

# Kin::PrdFile
# Represents a PolicyReportDocument file that contains lines of data grouped into blocks.
# This class provides methods to read the file, divide it into blocks, convert blocks into entries,
# and extract policy numbers from the entries.
require_relative 'error'
module Kin
  class PrdFile
    # The number of lines in each block
    BLOCK_SIZE = 4

    # Provides read-only access to the file path
    attr_reader :path

    # Initializes a PrdFile object with the given file path.
    #
    # @param path [String] The path to the `.prd` file.
    def initialize(path)
      @path = path
    end

    # Reads and returns the lines of the file, with trailing newlines removed.
    # The result is cached for subsequent calls.
    #
    # @return [Array<String>] An array of strings, each representing a line from the file.
    def lines
      @lines ||= File.readlines(path, chomp: true)
    end

    # Divides the file's lines into blocks of BLOCK_SIZE and converts them into Kin::FileBlock objects.
    # Each block represents a group of consecutive lines.
    #
    # @return [Array<Kin::FileBlock>] An array of FileBlock objects created from the file's lines.
    def blocks
      @blocks ||= (0...lines.size).step(BLOCK_SIZE).map do |i|
        Kin::FileBlock.new(lines, i)
      end
    end

    # Converts each block into a Kin::FileEntry object.
    # A FileEntry represents a processed block with additional structure and meaning.
    #
    # @return [Array<Kin::FileEntry>] An array of FileEntry objects created from the blocks.
    def entries
      @entries ||= blocks.map do |block|
        Kin::FileEntry.new(block)
      end
    end

    # Extracts policy numbers from each entry by converting their digits into Kin::PolicyNumber objects.
    #
    # @return [Array<Kin::PolicyNumber>] An array of PolicyNumber objects extracted from the entries.
    def policy_numbers
      @policy_numbers ||= entries.map(&:digits).map do |digits|
        Kin::PolicyNumber.new(digits)
      end
    end
  end
end
