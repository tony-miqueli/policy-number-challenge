# frozen_string_literal: true

require 'require_all'
require_all './kin'
require 'debug'

begin
  Kin::Service.new.call
rescue Kin::Error => e
  puts "Hello Kin::Error #{e}"
rescue StandardError => e
  puts "Hello StandardError #{e}"
ensure
  puts 'done'
end
