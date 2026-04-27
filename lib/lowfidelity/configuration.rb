module Lowfidelity
  class Configuration
    attr_accessor :enabled, :path_filter, :font, :default_on, :button

    def initialize
      @enabled = nil
      @path_filter = nil
      @font = "Caveat"
      @default_on = false
      @button = true
    end

    def enabled?
      return @enabled unless @enabled.nil?
      defined?(Rails) && Rails.env.development?
    end

    def path_allowed?(path)
      return true if @path_filter.nil?
      @path_filter.call(path)
    end
  end
end
