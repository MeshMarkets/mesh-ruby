Gem::Specification.new do |spec|
  spec.name          = "mesh-ruby"
  spec.version       = "1.0.0"
  spec.authors       = ["Project Mesh"]
  spec.summary       = "Mesh API client for Ruby"
  spec.description   = "Ruby client for the Mesh API"
  spec.homepage      = "https://github.com/project-mesh/mesh-ruby"
  spec.metadata["source_code_uri"] = "https://github.com/project-mesh/mesh-ruby"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.files         = Dir["lib/**/*"]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", "~> 2.7"
end
