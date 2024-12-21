# frozen_string_literal: true

# Kin::Service
# A service class that processes a file representing policy numbers.
# The service interprets policy numbers, and outputs their summaries and resolutions.
module Kin
  class Service
    # Path to the input file relative to the current directory
    INPUT_FILE_PATH = 'files/input.txt'

    attr_reader :file

    # Initializes the Service by loading the specified file.
    #
    # @raise [Errno::ENOENT] If the file does not exist at the specified path.
    def initialize
      # Load the input file using Kin::PrdFile
      @file = Kin::PrdFile.new(File.expand_path(INPUT_FILE_PATH, __dir__))
    end

    # Processes all policy numbers in the file, outputs their summaries and resolutions,
    # and ensures no enumerable return value (returns `nil` instead).
    #
    # @return [nil]
    def call
      policy_numbers.each do |pn|
        puts pn.to_summary_and_resolved
      end
      nil
    end

    private

    # Retrieves all policy numbers from the loaded file.
    # The result is cached for subsequent calls.
    #
    # @return [Array<Kin::PolicyNumber>] An array of policy numbers from the file.
    def policy_numbers
      @policy_numbers ||= file.policy_numbers
    end
  end
end
