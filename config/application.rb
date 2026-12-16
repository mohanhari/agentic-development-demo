require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "action_controller/railtie"

Bundler.require(*Rails.groups)

module Acme
  class Application < Rails::Application
    config.load_defaults 8.0
    config.autoload_lib(ignore: %w[ assets tasks ])

    # JSON API only; the React app in frontend/ is the UI.
    config.api_only = true

    config.generators do |g|
      g.test_framework :rspec
    end
  end
end
