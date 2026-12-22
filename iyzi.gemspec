# coding: utf-8
lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'iyzi/version'

Gem::Specification.new do |spec|
  spec.name          = "iyzi"
  spec.version       = Iyzi::VERSION
  spec.authors       = ["Demirhan Aydin"]
  spec.email         = ["demirhanaydin@gmail.com"]

  spec.summary       = %q{Iyzico ruby client}
  spec.description   = %q{Iyzico ruby client for api v1.0}
  spec.homepage      = "https://github.com/parasutcom/iyzi"
  spec.license       = "MIT"

  spec.files         = `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(test|spec|features)/}) }
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", '>= 1.10', '< 3'
  spec.add_dependency "base64"
  spec.add_dependency "activesupport", '> 4.1'

  spec.add_development_dependency "rake", ">= 10"
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "guard-rspec", "~> 4.7"
  spec.add_development_dependency "awesome_print", '~> 1.6'
  spec.add_development_dependency "webmock", "~> 3.0" # vcr 3 does not work with webmock 6
  spec.add_development_dependency "vcr", "~> 3.0"
  spec.add_development_dependency "cgi" # vcr 3 needs CGI.parse, which Ruby 4.0 no longer ships
  spec.add_development_dependency "codeclimate-test-reporter", "~> 0.5"
  spec.metadata["allowed_push_host"] = "https://rubygems.pkg.github.com/parasutcom"
end
