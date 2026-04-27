require "lowfidelity/version"
require "lowfidelity/configuration"
require "lowfidelity/payload"
require "lowfidelity/middleware"
require "lowfidelity/railtie" if defined?(Rails::Railtie)

module Lowfidelity
  class << self
    def configuration
      @configuration ||= Configuration.new
    end

    def configure
      yield configuration
    end

    def reset!
      @configuration = Configuration.new
    end
  end
end
