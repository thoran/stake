# test/gemspec_test.rb

require_relative './helper'

describe 'stake.gemspec' do
  let(:spec){Gem::Specification.load(File.expand_path('../stake.gemspec', __dir__))}

  it "is a valid specification" do
    _(spec.validate).must_equal(true)
  end

  it "is named stake" do
    _(spec.name).must_equal('stake')
  end

  it "takes its version from Stake::VERSION" do
    _(spec.version.to_s).must_equal(Stake::VERSION)
  end

  it "declares its runtime dependencies" do
    _(spec.runtime_dependencies.map(&:name).sort).must_equal(%w{bigdecimal http.rb})
  end

  it "ships itself" do
    _(spec.files).must_include('stake.gemspec')
  end

  it "ships every file under lib" do
    lib_files = Dir.chdir(File.expand_path('..', __dir__)){Dir['lib/**/*.rb']}
    _(lib_files - spec.files).must_be_empty
  end

  it "ships the documents and the tests" do
    _(spec.files).must_include('LICENSE')
    _(spec.files).must_include('README.md')
    _(spec.files).must_include('test/helper.rb')
  end

  it "ships neither the live check nor PROPOSED.md" do
    _(spec.files).wont_include('script/live_check')
    _(spec.files).wont_include('PROPOSED.md')
  end

  it "has a description which differs from its summary" do
    _(spec.description).wont_equal(spec.summary)
  end
end

describe 'stake.rb.gemspec' do
  it "is stake.gemspec under the other name" do
    bare = File.read(File.expand_path('../stake.gemspec', __dir__))
    dotted = File.read(File.expand_path('../stake.rb.gemspec', __dir__))
    _(dotted).must_equal(bare.gsub('stake.gemspec', 'stake.rb.gemspec').sub("spec.name = 'stake'", "spec.name = 'stake.rb'"))
  end
end
