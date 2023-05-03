require_relative "boot"

require "rails/all"

require 'active_record'
require 'carrierwave'
require_relative 'custom_log_formatter'

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module AncoraBlu
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.0
    config.hosts << "rails.ddns.net"
    config.autoload_paths += %W(#{config.root}/app/uploaders)
    config.action_dispatch.multipart_part_limit = 1024

    config.logger = ActiveSupport::Logger.new(STDOUT)
    config.logger.formatter = CustomLogFormatter.new

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")
  end
end
