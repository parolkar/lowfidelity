require_relative "lib/lowfidelity/version"

Gem::Specification.new do |spec|
  spec.name          = "lowfidelity"
  spec.version       = Lowfidelity::VERSION
  spec.authors       = ["Abhishek Parolkar"]
  spec.email         = ["abhishek@parolkar.com"]

  spec.summary       = "Toggle any Rails app into a low-fidelity black-and-white wireframe view."
  spec.description   = "Drop-in Rack middleware that injects a toggle button to render the current page as a hand-drawn-looking lo-fi wireframe. Useful for design reviews, screenshots, and concept critique."
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0"

  spec.files = Dir["lib/**/*.rb", "README.md", "hifidelity-lowfidelity.png"]
  spec.require_paths = ["lib"]

  spec.add_dependency "railties", ">= 6.0"
end
