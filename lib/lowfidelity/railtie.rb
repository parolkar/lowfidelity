module Lowfidelity
  class Railtie < ::Rails::Railtie
    initializer "lowfidelity.middleware" do |app|
      app.middleware.use Lowfidelity::Middleware
    end
  end
end
