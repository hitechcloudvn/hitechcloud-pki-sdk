# frozen_string_literal: true

# Credentials come from HITECHCLOUD_PKI_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/pki"

client = HiTechCloudPki::Client.new
puts "client ready: #{client.transport.base_url}"
