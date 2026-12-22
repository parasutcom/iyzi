source 'https://rubygems.org'

# Specify your gem's dependencies in iyzi.gemspec
gemspec

# CI also tests older versions, for example TEST_GEMS='faraday ~> 1.10.0, activesupport ~> 5.0.7'
ENV['TEST_GEMS'].to_s.split(',').each { |spec| gem(*spec.split(' ', 2)) }
