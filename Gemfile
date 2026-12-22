source ENV['GEM_SOURCE'] || "https://rubygems.org"

gemspec

def location_for(place, fake_version = nil)
  if place.is_a?(String) && place =~ /^((?:git[:@]|https:)[^#]*)#(.*)/
    [fake_version, { git: $1, branch: $2, require: false }].compact
  elsif place.is_a?(String) && place =~ /^file:\/\/(.*)/
    ['>= 0', { path: File.expand_path($1), require: false }]
  else
    [place, { require: false }]
  end
end

# Make sure these gem requirements are in sync with the gemspec. Specifically,
# the runtime_dependencies in openvox.gemspec match the runtime dependencies here
# (like openfact, semantic_puppet, and puppet-resource_api)

gem "openfact", *location_for(ENV['OPENFACT_LOCATION'] || ["~> 6.0"])
gem "semantic_puppet", *location_for(ENV['SEMANTIC_PUPPET_LOCATION'] || ["~> 1.0"])
gem "puppet-resource_api", *location_for(ENV['RESOURCE_API_LOCATION'] || ["~> 2.0"])
# Need to update the openssl gem on MacOS to avoid SSL errors.
# https://www.rubyonmac.dev/certificate-verify-failed-unable-to-get-certificate-crl-openssl-ssl-sslerror
gem 'openssl', '~> 3' if RUBY_PLATFORM =~ /darwin/

group(:features) do
  gem 'diff-lcs', '~> 1.3', require: false
  gem "hiera", *location_for(ENV['HIERA_LOCATION']) if ENV.has_key?('HIERA_LOCATION')
  gem 'hiera-eyaml', *location_for(ENV['HIERA_EYAML_LOCATION'])
  gem 'hocon', '~> 1.0', require: false
  # requires native libshadow headers/libs
  #gem 'ruby-shadow', '~> 2.5', require: false, platforms: [:ruby]
  gem 'minitar', '~> 1.0', require: false
  gem 'msgpack', '~> 1.2', require: false
  gem 'rdoc', '~> 8.0', require: false, platforms: [:ruby]
  # requires native augeas headers/libs
  # gem 'ruby-augeas', require: false, platforms: [:ruby]
  # requires native ldap headers/libs
  # gem 'ruby-ldap', '~> 0.9', require: false, platforms: [:ruby]
  gem 'openvoxserver-ca', '~> 3.0', require: false
  gem 'syslog', '>= 0.1.1', '< 1', require: false, platforms: [:ruby]
  gem 'CFPropertyList', '~> 4.0', require: false
end

group(:test) do
  # 1.16.0 - 1.16.2 are broken on Windows
  gem 'ffi', '>= 1.15.5', '< 2', '!= 1.16.0', '!= 1.16.1', '!= 1.16.2', require: false
  gem "json-schema", '>= 2', '< 7', require: false
  gem "rake", *location_for(ENV['RAKE_LOCATION'] || '~> 13.0')
  gem "rspec", "~> 3.1", require: false
  gem "rspec-expectations", ["~> 3.9", "!= 3.9.3"]
  gem "rspec-its", "~> 2.0", require: false
  gem 'rspec-mocks', '< 3.13.10', require: false # breaking change afterwards: https://github.com/rspec/rspec-mocks/pull/1596
  gem 'vcr', '~> 6.1', require: false
  gem 'webmock', '~> 4.0', require: false
  gem 'webrick', '~> 1.7', require: false
  gem 'yard', require: false
  # The source gemspec has the generic ruby platform, so declare this explicitly for Windows development and CI.
  gem 'win32ole', '>= 1.8', '< 2.0', require: false, platforms: [:windows]

  gem 'rubocop', '~> 1.93.0', require: false, platforms: [:ruby]
  gem 'rubocop-i18n', '~> 3.0', require: false, platforms: [:ruby]
  gem 'rubocop-performance', '~> 1.0', require: false, platforms: [:ruby]
  gem 'rubocop-rake', '~> 0.6', require: false, platforms: [:ruby]
  gem 'rubocop-rspec', '~> 3.0', require: false, platforms: [:ruby]
end

group(:development, optional: true) do
  gem 'memory_profiler', require: false, platforms: [:mri]
  gem 'pry', require: false, platforms: [:ruby]
  if RUBY_PLATFORM != 'java'
    gem 'ruby-prof', '>= 0.16.0', require: false
  end
end

group(:packaging) do
  gem 'packaging', *location_for(ENV['PACKAGING_LOCATION'] || '~> 0.105')
  if RUBY_VERSION >= '3.2'
    gem 'vanagon', *location_for(ENV['VANAGON_LOCATION'] || 'https://github.com/openvoxproject/vanagon#main')
  end
  gem 'artifactory'
  gem 'json', '< 4'
  gem 'octokit'
end

group(:documentation, optional: true) do
  gem 'gettext-setup', '~> 1.0', require: false, platforms: [:ruby]
  gem 'pandoc-ruby', require: false, platforms: [:ruby]
end

# `rake gen_manpages` needs these. They are in the release group as well
# because `rake release:prepare` regenerates the man pages.
group(:documentation, :release, optional: true) do
  gem 'ronn-ng', '~> 0.10.1', require: false, platforms: [:ruby]
  gem 'openvox-strings', require: false, platforms: [:ruby]
end

# exlude the windows platform, faraday doesn't install properly on it
# and we only generate the changelog in github linux runners
platforms :ruby do
  group :release, optional: true do
    gem 'faraday-retry', require: false
    gem 'github_changelog_generator', '~> 1.18', require: false
  end
end

if File.exist? "#{__FILE__}.local"
  eval(File.read("#{__FILE__}.local"), binding)
end

# vim:filetype=ruby
