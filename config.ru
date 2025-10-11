# This file is used by Rack-based servers to start the application.

require_relative "config/environment"

require 'lamby'

$rails_app = Rack::Builder.new do
  run Rails.application
end.to_app

run Lamby.handler
# Rails.application.load_server
