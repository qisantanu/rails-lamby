ENV['BUNDLE_GEMFILE'] ||= File.expand_path('Gemfile', __dir__)

# Add vendor/bundle to load path
$LOAD_PATH.unshift(File.expand_path('vendor/bundle/ruby/3.2.0/gems', __dir__))

require 'bundler/setup'

# Explicitly add lamby gem path
lamby_path = File.expand_path('vendor/bundle/ruby/3.2.0/gems/lamby-5.2.0/lib', __dir__)
$LOAD_PATH.unshift(lamby_path) if File.directory?(lamby_path)

require 'rack'

# Add missing Rack constants for compatibility
unless defined?(Rack::RACK_MULTITHREAD)
  Rack::RACK_MULTITHREAD = 'rack.multithread'.freeze
end
unless defined?(Rack::RACK_MULTIPROCESS)
  Rack::RACK_MULTIPROCESS = 'rack.multiprocess'.freeze
end
unless defined?(Rack::RACK_RUNONCE)
  Rack::RACK_RUNONCE = 'rack.run_once'.freeze
end

require 'lamby'
require_relative 'config/environment'

$rails_app ||= Rack::Builder.new do
  run Rails.application
end.to_app

def handler(event:, context:)
  Lamby.handler $rails_app, event, context
end
