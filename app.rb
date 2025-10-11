require 'lamby'
require_relative 'config/environment'

def handler(event:, context:)
  Lamby.handler $rails_app, event, context
end
