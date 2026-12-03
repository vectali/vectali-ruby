# frozen_string_literal: true

require_relative "lib/vectali/version"

Gem::Specification.new do |spec|
  spec.name = "vectali"
  spec.version = Vectali::VERSION
  spec.summary = "Vectali SDK"
  spec.description = "Vectali API client for image vectorization and vector downloads"
  spec.authors = ["Vectali"]
  spec.email = ["sacha.arbonel@gmail.com"]
  spec.license = "Apache-2.0"
  spec.homepage = "https://vectali.com"
  spec.required_ruby_version = ">= 3.1"
  spec.files = Dir.glob("lib/**/*.rb", base: __dir__).sort + %w[LICENSE NOTICE README.md provenance.json]
  spec.require_paths = ["lib"]
  spec.metadata = {
    "homepage_uri" => "https://vectali.com",
    "source_code_uri" => "https://github.com/vectali/vectali-ruby",
    "documentation_uri" => "https://vectali.com/docs/",
    "bug_tracker_uri" => "https://github.com/vectali/vectali-ruby/issues",
    "allowed_push_host" => "https://rubygems.org"
  }
end
