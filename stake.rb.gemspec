# stake.rb.gemspec

require_relative './lib/Stake/VERSION'

class Gem::Specification
  def dependencies=(gems)
    gems.each{|gem| add_dependency(*gem)}
  end

  def development_dependencies=(gems)
    gems.each{|gem| add_development_dependency(*gem)}
  end
end

Gem::Specification.new do |spec|
  spec.name = 'stake.rb'
  spec.version = Stake::VERSION

  spec.summary = "A Ruby API client for Stake share-trading platform."
  spec.description = "A Ruby API client for Stake (hellostake.com) share-trading platform."

  spec.author = 'thoran'
  spec.email = 'code@thoran.com'
  spec.homepage = 'https://github.com/thoran/stake'
  spec.license = 'MIT'

  spec.required_ruby_version = '>= 3.3'
  spec.require_paths = ['lib']

  spec.files = [
    'stake.rb.gemspec',
    Dir['lib/**/*.rb'],
    Dir['test/**/*.rb'],
    'CHANGELOG',
    'Gemfile',
    'LICENSE',
    'Rakefile',
    'README.md',
  ].flatten

  spec.dependencies = [
    ['bigdecimal', '>= 3.1'],
    ['http.rb', '~> 1.8'],
  ]

  spec.development_dependencies = %w{
    minitest
    minitest-spec-context
    rake
    webmock
  }
end
