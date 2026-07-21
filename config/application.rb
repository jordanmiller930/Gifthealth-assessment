require_relative 'boot'

require 'rails'
require 'active_model/railtie'
require 'active_record/railtie'

module GifthealthPharmacy
  class Application < Rails::Application
    config.load_defaults 7.0
    config.autoload_paths << Rails.root.join('lib')
    config.autoload_paths << Rails.root.join('app/services')
    config.autoload_paths << Rails.root.join('app/commands')
  end
end